1. Firebase Web App kiikree уже настроен в firebase/config.js.
2. Authentication -> Sign-in method -> Email/Password -> Enable. Settings -> Authorized domains -> добавить kiikree.github.io. Для Google включить провайдера; Apple/GitHub требуют отдельной настройки и не обязательны для шести пунктов.
3. Firestore Database -> Create database -> Rules: вставить содержимое firebase/firestore.rules и Publish.
4. Распаковать архив, скопировать содержимое в локальный клон своего репозитория (включая .github). Не удалять .git. git add . ; git commit -m "Complete mobile tasks" ; git push origin master.
5. GitHub Settings -> Actions -> General: разрешить workflow запись, если настройки организации позволяют. Pages -> Deploy from a branch -> master / (root).
6. Actions -> Flutter Build Web and APK -> последний запуск. После успеха скачать android-apk из Artifacts, распаковать и установить app-debug.apk на Android.
7. Открыть https://kiikree.github.io/ : Flutter — индикатор 3 секунды, строка, переход и возврат; Firebase — зарегистрироваться, перейти в Firestore, добавить запись, обновить, проверить документ в Console.
8. Локально: cd flutter_application_1, flutter pub get, flutter run -d chrome. Для Android при несовместимости исходных Gradle файлов пересоздать android командой flutter create . --platforms=android после резервной копии (CI делает это автоматически).
Важно: Flutter SDK и Android SDK отсутствуют в среде подготовки; сборка не проверена. Firebase настроен на kiikree; Authentication и Firestore нужно включить в Console. FCM и локальные уведомления не входят в шесть запрошенных пунктов и не реализованы. FutureBuilder демонстрирует учебную задержку, реальная БД находится на отдельной HTML странице, как у BlackTea-maker.
