From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffstat: 1.61 -> 1.62
Date: Fri, 17 Aug 2018 11:29:35 +0000
Message-ID: <45243.c413837134@nixpkgs.nixlore.dev>
In-Reply-To: <45243@nixpkgs.nixlore.dev>
References: <45243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45243#issuecomment-413837134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45243&attempt_id=74967c8e-76ef-4687-b1c7-a9f8af9ee9b3)

Attempted: diffstat

Partial log (click to expand)
```
/nix/store/bgii6n1si6za1ry0vbwnmiapzagcyrjm-coreutils-8.29/bin/install -c -m 644 ./diffstat.1 /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62/share/man/man1/diffstat.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62
shrinking /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62/bin/diffstat
gzipping man pages under /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62/bin
patching script interpreter paths in /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62
checking for references to /build in /nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62...
/nix/store/g1f36qq7fz7jkj2kb1540glbvv4f28gf-diffstat-1.62
```
