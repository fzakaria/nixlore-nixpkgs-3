From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Sat, 24 Nov 2018 00:40:02 +0000
Message-ID: <50976.c441333276@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441333276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50976&attempt_id=4ef70d8c-20c2-4822-9fb3-51312a094010)

Attempted: slang

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/c2d0nrjn63rlvyh233xyczf07sp3i2zr-slang-2.3.2
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sshza93lrn4hsk6p89phmqw82xdpccfg-slang-2.3.2-dev/lib
patching script interpreter paths in /nix/store/sshza93lrn4hsk6p89phmqw82xdpccfg-slang-2.3.2-dev
gzipping man pages under /nix/store/dn6pvlp4v4ppdd0ygdd90jlw617236dj-slang-2.3.2-man/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dn6pvlp4v4ppdd0ygdd90jlw617236dj-slang-2.3.2-man
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/98cx6vxwlbxshpa001i7zsic8jrwbsih-slang-2.3.2-doc
/nix/store/c2d0nrjn63rlvyh233xyczf07sp3i2zr-slang-2.3.2
```
