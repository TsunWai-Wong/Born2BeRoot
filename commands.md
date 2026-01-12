

### Signature
Check the singature in the .vdi file
```
sha256sum Born2beRoot.vdi | awk '{print $1}' > file.txt
```
OR
```
shasum Born2beRoot.vdi | awk '{print $1}' > file.txt
```

Compare
```
diff file.txt signature.txt
```

Clone the VM

### Configuration
Verify that no graphical interface is in use
```
ls /usr/bin/*session
```

Check the operation system being chosen
```
uname --kernel-version
```

Check the status of UFW service
```
sudo ufw status
```

Check the status of SSH service
```
sudo service ssh status
```

### User
List the members of groups sudo and user42
```
getent group group_name1 group_name2
```

List the strong password policy
```
nano /etc/login.defs
nano /etc/pam.d/common-password
```

Check invalid password is blocked
- Try to break it

Create a new user
```
sudo adduser user_name
```

Create a new group
```
sudo addgroup evaluating
```

assign an user to a group
```
sudo adduser user_name evaluating
```

### Hostname and Partitions
Check the hostname of the machine
```
hostname
```
OR
```
hostnamectl
```

Change the hostname
```
sudo nano /etc/hostname
sudo nano /etc/hosts
```

Reboot the machine
```
sudo reboot
```

Display the partitions of the virtual machine
```
lsblk
```

### Sudo
Verify that the sudo program is indeed installed
```
which sudo
```
OR
```
dpkg -l | grep sudo –
```

Assign new user to the "sudo" group
```
sudo adduser name_user sudo
getent group sudo
```

List the rules imposed for sudo
```
nano /etc/sudoers.d/sudo_config
```

Demonstrate the rules are active
- Try to break it

Verify that the "/var/log/sudo/" directory exists and contains at least one file
Verify history of commands used with sudo are inside the file
Try to run a command and verify the file is updated
```
cd
cd /var/log/sudo
ls
cat sudo_config
cat sudo.log
```

### UFW
Verify that the UFW program is installed
```
dpkg -s ufw
```

Verify that UFW is functioning correctly
```
sudo service ufw status
```

List the active rules in UFW
```
sudo ufw status numbered
```

Add a new rule to open port 8080
```
sudo ufw allow 8080
```

Delete a rule in UFW
```
sudo ufw delete num_rule
```

### SSH
Verify that the SSH service is indeed installed
```
which ssh
```
OR
```
dpkg -l | grep ssh –
```

Verify that SSH is functioning correctly
Verify that the SSH service uses only port 4242
```
sudo service ssh status
```

use SSH to connect with the new user created
(Of course, you must ensure that SSH cannot be used with the "root" user as indicated in the subject.)
```
# this has to be failed
ssh root@localhost -p 4241
```
```
ssh newuser@localhost -p 4241
```

### Script Monitoring
Open the monitoring script
```
cat monitoring.sh 
```

Modify the runtime of the script from 10 minutes to 1
```
sudo crontab -u root -e
```

Others

Check whether AppArmor is turned on
```
aa-enabled
```