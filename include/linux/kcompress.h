/* SPDX-License-Identifier: GPL-2.0 */
#ifndef _LINUX_KCOMPRESS_H
#define _LINUX_KCOMPRESS_H

#include <linux/kfifo.h>
#include <linux/wait.h>
#include <linux/numa.h>

#define KCOMPRESS_FIFO_SIZE 256

struct kcompress_t {
	wait_queue_head_t kcompressd_wait;
	struct task_struct *kcompressd;
	struct kfifo kcompress_fifo;
};

extern struct kcompress_t kcompress_data[MAX_NUMNODES];
int kcompressd(void *p);

#endif /* _LINUX_KCOMPRESS_H */
