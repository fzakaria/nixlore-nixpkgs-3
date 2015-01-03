From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 404 | debootstrap: 1.0.64.tar.xz -> 1.0.66.tar.gz
Date: Sat, 03 Jan 2015 15:47:17 +0000
Message-ID: <5547.c68598820@nixpkgs.nixlore.dev>
In-Reply-To: <5547@nixpkgs.nixlore.dev>
References: <5547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5547#issuecomment-68598820
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jolly good.. Hell if I can see what goes on:

```
chmod 755 dev

(cd dev && /nix/store/ndq9mp5wiafb8rcqg8kcsw9493z473hz-makedev-for-debootstrap/sbin/MAKEDEV std ptmx fd consoleonly)

make: *** [devices.tar.gz] Segmentation fault

builder for ‘/nix/store/n3ngqsi0zcjzricyq3lxwi3kzzg0k52r-debootstrap-1.0.66.drv’ failed with exit code 2

error: build of ‘/nix/store/n3ngqsi0zcjzricyq3lxwi3kzzg0k52r-debootstrap-1.0.66.drv’ failed

The invocation of "nix-build -A debootstrap /home/travis/.nox/nixpkgs" failed
```
