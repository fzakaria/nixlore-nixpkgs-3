From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.6.8 -> 2.12.7.1
Date: Sat, 10 Nov 2018 14:18:57 +0000
Message-ID: <50173.c437587033@nixpkgs.nixlore.dev>
In-Reply-To: <50173@nixpkgs.nixlore.dev>
References: <50173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50173#issuecomment-437587033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50173&attempt_id=0e21283d-2f3f-4b3c-a911-5e68a25a6651)

Attempted: calc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1
shrinking /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1/bin/calc
shrinking /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1/lib/libcustcalc.so.2.12.7.1
shrinking /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1/lib/libcalc.so.2.12.7.1
gzipping man pages under /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1/lib  /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1/bin
patching script interpreter paths in /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1
checking for references to /build in /nix/store/5pyh2lwlj2x45qgmahxxvp3ba7yv4xk4-calc-2.12.7.1...
```
