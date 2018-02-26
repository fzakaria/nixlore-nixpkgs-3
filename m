From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doclifter: 2.15 -> 2.17
Date: Mon, 26 Feb 2018 05:04:05 +0000
Message-ID: <35611.c368391062@nixpkgs.nixlore.dev>
In-Reply-To: <35611@nixpkgs.nixlore.dev>
References: <35611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35611#issuecomment-368391062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35611&attempt_id=3fba496e-8ea1-43a6-8ff3-9c86f48e716c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17
gzipping man pages under /nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17/bin 
patching script interpreter paths in /nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17
/nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17/bin/manlifter: interpreter directive changed from "/usr/bin/python -u" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python -u"
/nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17/bin/doclifter: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-doclifter-2.17.drv-0 in /nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17...
/nix/store/l2jl00f6gvvc17lsq27vvmw26md8nf4g-doclifter-2.17
```
