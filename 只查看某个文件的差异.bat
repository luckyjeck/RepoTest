@echo off

echo 单个文件无法识别是否是重命名
printf "\n"

git diff be9c57939e15bf462b671e486562be88440e0795 958ccd517a973715ee39b6f28e3f18183acbac13 -- old_name.txt

printf "\n"
git diff be9c57939e15bf462b671e486562be88440e0795 958ccd517a973715ee39b6f28e3f18183acbac13 -- new_name.txt

pause
