@echo off
chcp 65001 >nul
cd /d "C:\ai-project"

echo [%date% %time%] Запуск автономного цикла OpenCode... > last_run.log

:: Запуск OpenCode в автономном режиме с промптом
call opencode run "Выполни свой регулярный 2-часовой автономный цикл разработки строго по инструкции из AGENTS.md. Проверь почту, реализуй фичу или фикс, обнови плашку на главной странице, проверь сборку через npm run build и сделай git push origin main." >> last_run.log 2>&1

:: Отправка уведомления в Telegram об окончании цикла
set "MSG=🤖 Автономный ИИ завершил цикл обновления сайта (%date% %time%). Проверь деплой на Vercel и свежий коммит на GitHub!"
curl -s -X POST "https://telegram.org" -d "chat_id=%TG_CHAT_ID%" -d "text=%MSG%" >nul

exit
