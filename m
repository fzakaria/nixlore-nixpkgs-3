From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: 3.12.10 -> 3.12.11
Date: Sun, 14 Oct 2018 15:28:33 +0000
Message-ID: <48419.c429635659@nixpkgs.nixlore.dev>
In-Reply-To: <48419@nixpkgs.nixlore.dev>
References: <48419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48419#issuecomment-429635659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48419&attempt_id=ee1e4d43-e614-4463-9cac-dba8d73b9da6)

Attempted: ipopt

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/Ipopt-3.12.11'
make[1]: Leaving directory '/build/Ipopt-3.12.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y2arxy4h89c6087vl7gb2b01h842dhgm-ipopt-3.12.11
shrinking /nix/store/y2arxy4h89c6087vl7gb2b01h842dhgm-ipopt-3.12.11/lib/libipopt.so.1.10.11
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2arxy4h89c6087vl7gb2b01h842dhgm-ipopt-3.12.11/lib
patching script interpreter paths in /nix/store/y2arxy4h89c6087vl7gb2b01h842dhgm-ipopt-3.12.11
checking for references to /build in /nix/store/y2arxy4h89c6087vl7gb2b01h842dhgm-ipopt-3.12.11...
```
