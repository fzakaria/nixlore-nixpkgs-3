From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: Add darwin support
Date: Fri, 10 Aug 2018 06:59:48 +0000
Message-ID: <44850.c411994036@nixpkgs.nixlore.dev>
In-Reply-To: <44850@nixpkgs.nixlore.dev>
References: <44850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44850#issuecomment-411994036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44850&attempt_id=ee56b374-beab-4bb7-9650-061aaa5812be)

Attempted: lcalc

Partial log (click to expand)
```
install -m 644 -t /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23/include/libLfunction ../include/*.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23
shrinking /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23/bin/lcalc
shrinking /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23/lib/libLfunction.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23/lib  /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23/bin
patching script interpreter paths in /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23
checking for references to /build in /nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23...
/nix/store/w1i9mdc05z1z8cqfmg1q1k36hqvjw7za-lcalc-1.23
```
