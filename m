From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25p1 -> 1.8.26
Date: Thu, 15 Nov 2018 19:25:36 +0000
Message-ID: <50422.c439160272@nixpkgs.nixlore.dev>
In-Reply-To: <50422@nixpkgs.nixlore.dev>
References: <50422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50422#issuecomment-439160272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50422&attempt_id=1ed933d8-7d22-426d-80d1-e752d2ca9da4)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/libexec/sudo/sudoers.so
shrinking /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/libexec/sudo/group_file.so
shrinking /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/libexec/sudo/libsudo_util.so.0.0.0
gzipping man pages under /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/share/man/
strip is /nix/store/s2azzxwmnjql93c8xwrdhp48xrmki1yz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/libexec  /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/bin  /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/sbin
patching script interpreter paths in /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26
checking for references to /build in /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26...
moving /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/sbin/* to /nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26/bin
/nix/store/n0inzkdjj41fb1my53k348lqz7xckpl8-sudo-1.8.26
```
