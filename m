From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 21:55:44 +0000
Message-ID: <42762.c401483885@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401483885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=ea00135a-d217-4d78-a596-522c40d386fc)

Attempted: gnome3.california, libical, xfce.orage, xfce4-13.orage

Partial log (click to expand)
```
shrinking /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/lib/xfce4/panel/plugins/liborageclock.so
shrinking /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/bin/tz_convert
shrinking /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/bin/globaltime
shrinking /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/bin/orage
gzipping man pages under /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/lib  /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1/bin
patching script interpreter paths in /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1
checking for references to /build in /nix/store/zy4j7rvwrvfz6b7lx9q4pvv0n7v7qyf1-orage-4.12.1...
error: build of '/nix/store/0a1s3wfzil5amwlnjhy1nb194snbc64d-california-0.4.0.drv' failed
```
