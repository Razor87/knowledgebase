#!/bin/bash
# clear-cache.sh
echo "开始清除缓存"
sync;sync;sync #写入硬盘，防止数据丢失
sleep 15 #延迟15秒
# 1-清除页面缓存
# 2-清除目录项和inode缓存
# 3-清除页面缓存、目录项和inode缓存
echo 3 > /proc/sys/vm/drop_caches
