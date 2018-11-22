From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Thu, 22 Nov 2018 14:08:23 +0000
Message-ID: <50904.c441041315@nixpkgs.nixlore.dev>
In-Reply-To: <50904@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#issuecomment-441041315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50904&attempt_id=97c0a094-8a9c-4223-b3f4-c15bf5e455df)

Attempted: lizardfs

Partial log (click to expand)
```
shrinking /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/bin/lizardfs-admin
gzipping man pages under /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/bin  /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/sbin
patching script interpreter paths in /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0
/nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/sbin/mfsrestoremaster: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
/nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/bin/mfstools.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0...
moving /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/sbin/* to /nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0/bin
/nix/store/7r1rrxfhmmvaay17hwy6ydlndh7vj108-lizardfs-3.12.0
```
