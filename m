From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk 5.2.2 fails to start
Date: Wed, 26 Feb 2020 03:40:45 +0000
Message-ID: <81074.c591222942@nixpkgs.nixlore.dev>
In-Reply-To: <81074@nixpkgs.nixlore.dev>
References: <81074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81074#issuecomment-591222942
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
total 28
-rw-r--r--  1 root    root       5 Feb 25 10:22 acpid.pid
srw-rw-rw-  1 root    root       0 Feb 25 10:22 acpid.socket
-rw-------  1 root    root       0 Feb 25 10:23 agetty.reload
drwxr-xr-x  2 root    root      40 Feb 25 10:22 binfmt
lrwxrwxrwx  1 root    root      92 Feb 25 10:22 booted-system -> /nix/store/g15bgzmqmxvnc7h40sx1p95ya5irm9mn-nixos-system-tuxbox-xps15-19.09.2155.57a4956bc25
-rw-r--r--  1 root    root       4 Feb 25 10:22 bumblebeed.pid
srw-rw----  1 root    wheel      0 Feb 25 10:22 bumblebee.socket
drwxr-xr-x  2 root    root      40 Feb 25 10:23 cryptsetup
drwxr-xr-x  2 root    root      60 Feb 25 10:22 cups
lrwxrwxrwx  1 root    root      92 Feb 25 21:54 current-system -> /nix/store/5d9qzvscsv0j711klnwc19c4fjyk3835-nixos-system-tuxbox-xps15-19.09.2155.57a4956bc25
drwxr-xr-x  2 root    root      60 Feb 25 10:22 dbus
-rw-r--r--  1 root    root       5 Feb 25 19:46 dhclient-wlp2s0.pid
drwx------  8 root    root     180 Feb 25 13:34 docker
-rw-r--r--  1 root    root       4 Feb 25 10:23 docker.pid
srw-rw----  1 root    docker     0 Feb 25 10:22 docker.sock
prw-------  1 root    root       0 Feb 25 10:22 initctl
drwxr-x---  2 root    root       0 Feb 25 10:22 keys
drwx--x--x  3 lightdm lightdm   60 Feb 25 15:37 lightdm
-rw-r--r--  1 root    root       5 Feb 25 19:46 lightdm.pid
drwxr-xr-x  2 root    root      60 Feb 25 10:22 lock
drwxr-xr-x  2 root    root      40 Feb 25 10:22 log
drwxr-xr-x  2 root    root      40 Feb 25 10:22 mount
drwxr-xr-x  4 root    root     140 Feb 25 19:46 NetworkManager
drwxr-xr-x  3 root    root      60 Feb 25 10:22 nixos
drwxr-xr-x  2 nscd    nscd      80 Feb 25 19:46 nscd
lrwxrwxrwx  1 root    root      58 Feb 25 10:22 opengl-driver -> /nix/store/v1vk4j1nbv32913jkvrr6khsz9xa099c-opengl-drivers
drwxr-xr-x  4 root    root      80 Feb 25 19:46 resolvconf
-rw-r--r--  1 root    root       5 Feb 25 10:22 sshd.pid
drwx--x--x  3 root    root      60 Feb 25 10:24 sudo
drwxr-xr-x 21 root    root     520 Feb 25 21:54 systemd
drwxr-xr-x  2 root    root      60 Feb 25 10:22 thermald
drwxr-xr-x  2 root    root      80 Feb 25 20:20 tlp
drwxr-xr-x  2 root    root      60 Feb 25 10:22 tmpfiles.d
drwxr-xr-x  8 root    root     180 Feb 25 22:39 udev
drwx------  2 root    root      40 Feb 25 10:23 udisks2
drwxr-xr-x  3 root    root      60 Feb 25 19:46 user
-rw-rw-r--  1 root    utmp    1152 Feb 25 19:46 utmp
drwxrwxrwt  3 root    root      80 Feb 25 21:54 wrappers
-rw-------  1 root    root       0 Feb 25 10:23 xtables.lock
```

That might be it. Let me try that out!
