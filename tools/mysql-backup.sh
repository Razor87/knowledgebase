#!/bin/bash
# mysql-backup.sh
# 备份MySQL数据库，并删除30天前的备份文件

# 需要替换以下变量：
# DBNAME：数据库名称
# USERNAME：数据库用户名
# PASSWORD：数据库密码
# BACKUPDIR：备份文件存储目录
DATE=$(date +%Y-%m-%d_%H:%M)
DBNAME="${DBNAME:-mydatabase}"
USERNAME="${USERNAME:-root}"
PASSWORD="${PASSWORD:-password}"
BACKUPDIR="${BACKUPDIR:-/data/db/backup/}"

if [ ! -d "${BACKUPDIR}" ]; then
    mkdir -p ${BACKUPDIR}
fi

FILE1="${BACKUPDIR}${DBNAME}-$DATE.sql.gz"
echo "备份开始！"
mysqldump --user=${USERNAME} --password=${PASSWORD} ${DBNAME} | gzip > ${FILE}
echo "备份完成！${FILE}"
find "${BACKUPDIR}" -type f ! -newermt "30 days ago" -delete
