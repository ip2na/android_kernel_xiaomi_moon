#!/bin/bash
# Build the MediaTek vendor modules in vendor/mediatek/kernel_modules
# against an already built kernel tree.
# usage: vendor/mediatek/build-modules.sh <objdir> [logdir]

kdir=$(cd "$(dirname "$0")/../.." && pwd)
out=$(cd "${1:?usage: $0 <objdir> [logdir]}" && pwd)
logs=${2:-$out/../logs}
mkdir -p "$logs"
logs=$(cd "$logs" && pwd)
base=$kdir/vendor/mediatek/kernel_modules
mali=gpu/mt6768/mali_valhall/mali-r32p1/drivers

export TOP=$kdir
export MTK_ANDROID_EMI=y MTK_ANDROID_WMT=y WIFI_IP_SET=1 WLAN_CHIP_ID=6768
export MTK_COMBO_CHIP=CONNAC CONFIG_MTK_COMBO_WIFI_HIF=axi MTK_WLAN_SERVICE=yes
export BT_PLATFORM=connac1x

mods="connectivity/common
connectivity/wlan/adaptor
connectivity/bt/mt66xx/wmt
connectivity/gps/gps_stp
connectivity/fmradio
$mali/base/arm/memory_group_manager
$mali/base/arm/protected_memory_allocator
$mali/gpu/arm/midgard
met_drv_v3"

symvers=
failed=0
: > "$logs/summary.txt"
for d in $mods; do
    src=$base/$d
    log=$logs/$(echo "$d" | tr / _).log
    name=
    extra=
    case $d in
    */adaptor) name=wmt_chrdev_wifi ;;
    */fmradio) extra="CFG_FM_PLAT=mt6631 CFG_FM_CHIP=mt6631 CFG_BUILD_CONNAC2=false" ;;
    gpu/*) extra="MTK_PLATFORM_VERSION=mt6768 LOCAL_MTK_GPU_VERSION=mali_valhall_r32p1_mt6768 BUILD_RULE=OOT CONFIG_MALI_MEMORY_GROUP_MANAGER=y CONFIG_MALI_PROTECTED_MEMORY_ALLOCATOR=y KERNEL_SRC=$kdir" ;;
    esac
    if make -C "$kdir" O="$out" LLVM=1 LLVM_IAS=1 -j"$(nproc)" M="$src" \
        ${name:+MODULE_NAME=$name} AUTOCONF_H="$out/include/generated/autoconf.h" \
        $extra KBUILD_EXTRA_SYMBOLS="$symvers" modules > "$log" 2>&1; then
        echo "OK    $d" | tee -a "$logs/summary.txt"
        symvers="$symvers $src/Module.symvers"
    else
        echo "FAIL  $d" | tee -a "$logs/summary.txt"
        grep -m15 -E -B3 'error:|Error [0-9]|undefined!|No rule' "$log" || tail -20 "$log"
        failed=1
    fi
done
exit $failed
