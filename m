From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Provide apparmor_parser
Date: Sat, 24 Nov 2018 14:46:24 +0000
Message-ID: <50831.c441372954@nixpkgs.nixlore.dev>
In-Reply-To: <50831@nixpkgs.nixlore.dev>
References: <50831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50831#issuecomment-441372954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50831&attempt_id=7ef051d9-c44f-47f6-a1df-4149bcd8d46c)

Attempted: lxd

Partial log (click to expand)
```
shrinking /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin/bin/fuidshift
shrinking /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin/bin/lxd-p2c
shrinking /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin/bin/lxd-benchmark
shrinking /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin/bin/.lxd-wrapped
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin/bin
patching script interpreter paths in /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin
checking for references to /build in /nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/bj520jracim907zbla6zmqilrqkjr78w-lxd-3.0.2-bin
```
