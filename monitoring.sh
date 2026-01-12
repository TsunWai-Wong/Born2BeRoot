#!/bin/bash

# ARCH
# uname: command to print details of operation system
arch=$(uname -a)

# CPU PHYSICAL
# /proc/cpuinfo: file containing information about CPU (its type, brand, model, performance)
cpuf=$(grep "physical id" /proc/cpuinfo | wc -l)

# CPU VIRTUAL
# Virtual CPU: A slice of real CPU resources that the hypervisor schedules onto physical CPUs. 
# Multiple vCPUs can time-share a single physical core
cpuv=$(grep "processor" /proc/cpuinfo | wc -l)

# RAM
# free: command to check memory status
# --mega: the flag to display memory sizes in megabytes (MB)
# swap: a space in the disk that can be used when RAM is not enough
# awk: search for pattern which 1st column = "Mem:", then take action to print the 3rd column
ram_total=$(free --mega | awk '$1 == "Mem:" {print $2}')
ram_use=$(free --mega | awk '$1 == "Mem:" {print $3}')
ram_percent=$(free --mega | awk '$1 == "Mem:" {printf("%.2f"), $3/$2*100}')

# DISK
# df: displays information about file system disk space usage
# filter /dev/: get all real block devices (Physical disks and partitions)
# filter out /boot: remove the boot partition as it is not relevant to application or data storage
# boot: this means starting the machine from a powered-off state
disk_total=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{disk_t += $2} END {printf ("%.1fGb\n"), disk_t/1024}')
disk_use=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{disk_u += $3} END {print disk_u}')
disk_percent=$(df -m | grep "/dev/" | grep -v "/boot" | awk '{disk_u += $3} {disk_t+= $2} END {printf("%d"), disk_u/disk_t*100}')

# CPU LOAD
# vmstat: command to show system statistics
# 1 4: do it every 1 second, for 4 times
# cpu_occupied = 100 - cpu_left
cpul=$(vmstat 1 4 | tail -1 | awk '{printf $15}')
cpu_op=$(expr 100 - $cpul)
cpu_fin=$(printf "%.1f" $cpu_op)

# LAST BOOT
# who: command to print all logged-in users
# -b: flag to display the time of the last system boot
lb=$(who -b | awk '$1 == "system" {print $3 " " $4}')

# LVM USE
# lsblk: command to list all the block devices
# -gt: check whether the value is greater than 0 in the if condition
lvmu=$(if [ $(lsblk | grep "lvm" | wc -l) -gt 0 ]; then echo yes; else echo no; fi)

# TCP CONNECTIONS
# ss: command to display Socket Statistics
# socket: an endpoint for sending/receiving data in a program
# -t: flag to show only TCP sockets
# -a: flat to show both listening and non-listening (active) sockets
# ESTAB: it means that the socket is stall active
tcpc=$(ss -ta | grep ESTAB | wc -l)

# USER LOG
# users: command to show the user names of users currently logged in
ulog=$(users | wc -w)

# NETWORK
# hostname: command to display the computer's network name (hostname)
# ip link: command to show the network interfaces
ip=$(hostname -I)
mac=$(ip link | grep "link/ether" | awk '{print $2}')

# SUDO
# journalctl: command to view all journal entries of system logs
# _COMM=sudo: filter the entries by specifying its path
# _COMM: refer to an executable script
cmnd=$(journalctl _COMM=sudo | grep COMMAND | wc -l)

# broadcast to all users
wall "	Architecture: $arch
	CPU physical: $cpuf
	vCPU: $cpuv
	Memory Usage: $ram_use/${ram_total}MB ($ram_percent%)
	Disk Usage: $disk_use/${disk_total} ($disk_percent%)
	CPU load: $cpu_fin%
	Last boot: $lb
	LVM use: $lvmu
	Connections TCP: $tcpc ESTABLISHED
	User log: $ulog
	Network: IP $ip ($mac)
	Sudo: $cmnd cmd"