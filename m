From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xidlehook: 0.6.0 -> 0.6.1
Date: Sat, 24 Nov 2018 09:19:26 +0000
Message-ID: <50550.c441354442@nixpkgs.nixlore.dev>
In-Reply-To: <50550@nixpkgs.nixlore.dev>
References: <50550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50550#issuecomment-441354442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50550&attempt_id=aab471d7-8868-4f36-b1d9-34441412f04c)

Attempted: xidlehook

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1
shrinking /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1
shrinking /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1/bin/xidlehook
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1/bin
patching script interpreter paths in /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1
checking for references to /build in /nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1...
/nix/store/xdcs5z61j97gjm3l76j3ljz8awh8bjdy-xidlehook-0.6.1
```
