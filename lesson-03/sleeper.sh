echo "Дата и колтчество процессов"
for i in {1..10}; do
	current_time=$(date +%H:%M:%S)
	process_count=$(ps -ef | wc -l)
	echo "$current_time $process_count"
	sleep 5
done

echo "Информацтя о процессоре"
cat /proc/cpuinfo > cpu_info.txt
echo "Информация о процессоре записана в cpu_info.txt"

echo "Информация об ОС"
cat /etc/os-release | grep NAME > os+info.txt
echo "Информация об ОС записана в os_info.txt"

echo "Информация об ОС без NAME="
cat /etc/os-release | grep NAME | awk -F= '{print $2}' | tr -d '"' > os_name.txt
echo "Только имя ОС записано в os_name.txt"

echo "Создание файлов от 50.txt до 100.txt"
for i in {50..100}; do
	touch "${i}.txt"
done
echo "Файлы созданы"

