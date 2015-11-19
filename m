From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Thu, 19 Nov 2015 08:11:21 +0000
Message-ID: <11018.c157985342@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-157985342
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank You for Your anser.  :-) My "results":

```
pi@raspberrypi / $ nice -n10 nix-env -iA nixpkgs.hello
error: ‘/nix/var/nix/profiles/per-user/pi’ is not a symlink
pi@raspberrypi / $ ls -lha /nix/var/nix/profiles/per-user/
total 12K
drwxr-xr-x 3 pi pi 4.0K Nov 18 21:50 .
drwxr-xr-x 3 pi pi 4.0K Nov 18 21:50 ..
drwxr-xr-x 2 pi pi 4.0K Nov 19 08:07 pi
pi@raspberrypi / $ date
Thu Nov 19 08:08:37 UTC 2015
pi@raspberrypi / $ uname -a
Linux raspberrypi 4.1.7+ #817 PREEMPT Sat Sep 19 15:25:36 BST 2015 armv6l GNU/Linux
pi@raspberrypi / $ which nix-env 
/home/pi/inst/nix/bin/nix-env
pi@raspberrypi / $ nix-env --version
nix-env (Nix) 1.10
pi@raspberrypi / $
```
