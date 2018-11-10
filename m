From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-desktop-base: 2018.7.23 -> 2018.10.29
Date: Sat, 10 Nov 2018 11:38:48 +0000
Message-ID: <50161.c437577871@nixpkgs.nixlore.dev>
In-Reply-To: <50161@nixpkgs.nixlore.dev>
References: <50161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50161#issuecomment-437577871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50161&attempt_id=ed0f962c-9351-4b15-92c9-2e7ba14fa3e2)

Attempted: deepin.deepin-desktop-base

Partial log (click to expand)
```
echo "15.6,Panda,panda,2018-06-15" >> /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29/share/distro-info/deepin.csv
echo "15.7,Panda,panda,2018-08-15" >> /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29/share/distro-info/deepin.csv
echo "15.8,Panda,panda,2018-11-25" >> /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29/share/distro-info/deepin.csv
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29/lib
patching script interpreter paths in /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29
checking for references to /build in /nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29...
/nix/store/c8iikl0fbf3qfmc69yy6kz7ysryh3mi1-deepin-desktop-base-2018.10.29
```
