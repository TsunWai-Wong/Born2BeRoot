_This project has been created as part of the 42 curriculum by tswong._

### Description
This is a project of setting up a virtual machine with the following specifications:

Virtual Machine: Born2beRoot
Memory allocated: 1024 MB
Storage: 20 GB
Operation System: Linux Debian (64-bit)
Partition Disk:
Usage of LVM: Yes

### Instructions
1. Start VirtualBox
2. Go to the virtual machine named as "Born2beRoot"
3. Click the "Start" button
4. Enter the user credentials

### Resources
YouTube playlist on virtual machine: https://youtube.com/playlist?list=PLvrGkX6pcHIC8-UKfChyYGcQtvJtniH3c&si=CUohoB1oUjJoZK4j

AI was used for me to ask and clarify some concepts including Mandatory Access Control system, SSH, strong password policy, operation system, and etc.

### Project Description

Main design choices made during the setup 
1. Partitioning
The physical disk (sda) is divided into 3 partitions.
- sda1: boot partition, used for setting up the systam initially
- sda2: extended partition
- sda3: divided into 3 logical volumes.
	- root: operating system files
	- swap: virtual memory used when RAM is full.
	- home: users' files

The partitions are encrypted with LVM.
The Disk size is appropriate given the size of the operation system and the services which are relatively light.

2. Security Policies

UFW firewall
UFW firewall is used to control and restrict network traffic, allowing only authorized connections and blocking potential attacks.

Only port 4242 is left open for incoming traffic to minimize the VM’s attack surface by allowing access only to the necessary SSH service.

Secure Shell (SSH)
Secure Shell (SSH) is used to allow secure remote access and administration of the system over an encrypted connection.

*How does SSH work?
```
// Client
signature = sign(challenge, private_key)

// Server
verify(challenge, signature, public_key)
```
The public key is placed on the server. The server uses it to issue and verify a challenge (some random data) that can only be solved with the private key.
The private key only stays in the client.
1. The remote machine proves its identity using a public key
2. Both sides agree on encryption keys to secure the connection
3. User authenticates using a password or a private key
4. All commands and data are sent through the encrypted tunnel

Strong password policy
strong password policy is used to prevent attackers from easily guessing or brute-forcing user credentials. It reduces the risk of unauthorized access.

A password:
- expires every 30 days
- cannot modified again in fewer than 2 days
- is at least 10 characters long (with uppercase letter, lowercase letter and number)
- must not include the name of the user

3. User Management
The following arrangemnts are made to separate administrative privileges from normal user identity.

Groups:
- sudo: with administrative rights
- user42: without administrative rights

Users:
tswong: belong to the groups tswong, sudo and user42.
root user: used to carry one administration tasks.

4. Services installed
The followings are installed via apt:
sudo: Allows authorized users to run administrative commands securely without logging in as the root user
openssh-server: Enables secure remote access of the VM via encrypted SSH connections
ufw: Provides a simple way to control and restrict network traffic to the VM using firewall rules
libpam-pwquality: Enforces strong password policies to improve authentication security on the VM

Key Concepts

Debian vs Rocky Linux
In general, Debian has a longer history with more community-driven support. It is more easier to use for individual users.

| | Debian | Rocky |
| ------------- | ------------- | ------------- |
| History | Older | Newer|
| Purpose  | general-purpose  | Enterprise infrastructure|
| Release cycle | driven by community testing | corporate-style release timeline |
| Community Size | Very large | Growing |

AppArmor vs SELinux
Both of them are Mandatory Access Control (MAC)* system.
In general, AppArmor's rules are more human-readable and easier to use for beginers.

| | AppArmor | SELinux |
| ------------- | ------------- | ------------- |
| Platform | Debian, Ubuntu | Rocky,... |
| Security model | Simpler (What can this application access?) | Fine-grained, system-wide (Every resoure gets a labels. Then we restrict what type is allowed to interact with what type) |
| Ease of Use | Easier | Harder|
| Flexibility | Moderate | Very high|

*What is a Mandatory Access Control (MAC)?
It is a security system where the computer decides who can access information based on strict security policies, and users cannot change these rules themselves.

UFW vs firewalld
Both of them are used to control network traffic.
In general, UFW is easier to use for beginers.

| | UFW | firewalld |
| ------------- | ------------- | ------------- |
| Platform | Debian, Ubuntu | Rocky,... |
| Management style | Rule-based (specify instructions based on criteria like source/destination IP addresses, ports, and protocols) | Zone-based (logically dividing networks into zones with different trust levels) |
| Ease of Use | Easier | Harder|
| Usage | for simpler system | Scalability|

VirtualBox vs UTM
In general, VirtualBox is mature and feature-rich, while UTM is designed for modern Apple platforms.

| | VirtualBox | UTM |
| ------------- | ------------- | ------------- |
| Platform | Windows, Linux, macOS | macOS, iOS |
| Virtualization tech | Hardware virtualization (VT-x / AMD-V) | Apple Hypervisor + QEMU |


apt vs aptitude

| | apt | aptitude |
| ------------- | ------------- | ------------- |
| Ease of Use | Simple | more advanced features |
| User interface | Command-line only | CLI and optional text-based UI |
| History | Newer | Older |
| Usage | Everyday package management | Deeper control |



Other concepts

Hypervisor: Split one real machine into multiple virtual machines (e.g. VirtualBox)
snapshot: a save point of the state of the VM. It includes system settings, installed software state, memory and disk state. 
hostname: name of device on a network. A hostname can be translated into an IP. 

File system:
/bin/: executable programs (linked to /usr/bin)
/boot/: files needed by the bootloader
/dev/: files created by physical (e.g. disk ) and virtual devices 
/etc/: configuration files and start-up scripts
/home/: directories for individual users
/usr/: Where the programs are. The actual location of the files in /bin/
/var/: system-specific variable files (logs, temporary message files)

awk: tool designed for data formatted in columns
sed: tool to edit string (search a pattern and replace with another one)

TTY: text-based way to talk to a computer
VS 
normal terminal: terminal emulator with graphical interface

Prohibit connecting using SSH as root
why? Root is too powerful. If an attacker logs in as root, the system is fully compromised
How?
Go to SSH server configuration file. Set "PermitRootLogin no"
```
sudo nano /etc/ssh/sshd_config
```

Paths that can be used by sudo must be restricted: why and how?
What is a path?
For path like "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin", the machine searches these locations in order until it finds the file (e.g. ls)

Why?
Prevent fake commands being ran

How?
Go to "/etc/sudoers" and edit the secure paths
