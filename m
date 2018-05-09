From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Netperf love
Date: Wed, 09 May 2018 06:31:15 +0000
Message-ID: <40202.c387634473@nixpkgs.nixlore.dev>
In-Reply-To: <40202@nixpkgs.nixlore.dev>
References: <40202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40202#issuecomment-387634473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40202&attempt_id=56bbfec8-b7c4-43f4-9601-f72075c2f351)

Attempted: netperf

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git
shrinking /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git/bin/netperf
shrinking /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git/bin/netserver
gzipping man pages under /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git/bin
patching script interpreter paths in /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git
checking for references to /build in /nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git...
/nix/store/gsbj02a3ikygpw0k2x58ljc1klqkp3r6-netperf-git
```
