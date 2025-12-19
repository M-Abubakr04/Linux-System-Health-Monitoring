
#!/bin/bash
test()
{

echo "**********Checking the Hostname of the system**********"

operating_system_name=$(hostname)
echo "The Hostname name is $operating_system_name"

echo "**********Checking the Version of the system**********"

version=$( cat /etc/*release | sed -n '6p' | tr -d "VERSION","LTS(Focal Fossa)","=",'"')
echo "The os Version is $version"

echo "**********Checking the uptime of the system**********"

operation_time=$( uptime | cut -c 1-18)

echo "The uptime of os is $operation_time"

echo "**********Checking the Disk usage of the system**********"


df -h | awk '$1=="/dev/sda1" || $1=="/dev/sda5" {
    usage=$5
    gsub("%","",usage)

    if (usage > 85)
        print "HIGH USAGE: " $1 " is " $5 " full"
    else
        print "OK: " $1 " usage is normal (" $5 ")"
}'


#echo "The disk usage is as follows $disk_usage"

}
echo "This script is used for basic system health monitoring,Please check your Home directory"
#test >>/var/log/.system_health.log #If you want to run it as sudo un comment this

test >>"$HOME/system_health.log"

echo "**********Addtionally Please enter the service name you want to check the  status of**********"

echo -n "Enter the service name you want to check running in your system or not:"

read service_name

service_status=$(systemctl is-active $service_name)

if [[ $service_status==active ]]; then
        echo "The service is:$service_status"
else
        echo "The service is:$service_status"

fi
