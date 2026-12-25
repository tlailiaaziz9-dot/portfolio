chmod +x scripts/*.sh

./scripts/new-project.sh "Weather CLI" "A Python script that prints tomorrow's forecast."
./scripts/new-project.sh "Uni timetable" "My class schedule as a website."

python3 -m http.server 8080 --directory site &
sleep 1                           # give the server a second to start
./scripts/healthcheck.sh          # ✅ UP
echo $?                           # 0
kill %1                           # stop the background server
./scripts/healthcheck.sh          # ❌ DOWN
echo $?                           # 1

git add .
git commit -m "feat: add new-project and healthcheck scripts"
git push

