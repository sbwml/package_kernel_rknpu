# SPDX-License-Identifier: GPL-2.0

TARGET = rknpu

obj-m += $(TARGET).o

$(TARGET)-objs := \
	rknpu_drv.o \
	rknpu_reset.o \
	rknpu_job.o \
	rknpu_debugger.o \
	rknpu_iommu.o \
	rknpu_devfreq.o \
#	rknpu_mem.o

ccflags-y += -I$(srctree)/$(src)/include
ccflags-y += -I$(src)/include
ccflags-y += -Wno-error -Wno-unused-function
