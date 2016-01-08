From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: nixos-rebuild writing to file: No space left on device
Date: Fri, 08 Jan 2016 16:21:22 +0000
Message-ID: <12241.c170045835@nixpkgs.nixlore.dev>
In-Reply-To: <12241@nixpkgs.nixlore.dev>
References: <12241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12241#issuecomment-170045835
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
root@hackbook> df                                                                                                                                                                                                                                                               ~
Filesystem               Size  Used Avail Use% Mounted on
devtmpfs                 797M     0  797M   0% /dev
tmpfs                    3.9G  5.5M  3.9G   1% /run
/dev/disk/by-label/root   50G   49G  397M 100% /
tmpfs                    7.8G  6.5M  7.8G   1% /dev/shm
tmpfs                    7.8G  240K  7.8G   1% /var/setuid-wrappers
tmpfs                    7.8G     0  7.8G   0% /sys/fs/cgroup
tmpfs                     10G   50M   10G   1% /tmp
/dev/sda1                511M  134M  378M  27% /boot
/dev/mapper/nixos-home    99G   45G   54G  46% /home
tmpfs                    1.6G   64K  1.6G   1% /run/user/1000
```
