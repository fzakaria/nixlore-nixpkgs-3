From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luafilesystem: 1.6.3 -> 1.7.0.2
Date: Tue, 20 Mar 2018 23:14:37 +0000
Message-ID: <37500.c374789158@nixpkgs.nixlore.dev>
In-Reply-To: <37500@nixpkgs.nixlore.dev>
References: <37500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37500#issuecomment-374789158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37500&attempt_id=d83fb67b-2ba6-40cc-abc3-5d3ae62d4c3b)

Attempted: lua52Packages.luafilesystem

Partial log (click to expand)
```
mkdir -p /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2/lib/lua/5.2
cp src/lfs.so /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2/lib/lua/5.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2
shrinking /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2/lib/lua/5.2/lfs.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2/lib
patching script interpreter paths in /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2
checking for references to /build in /nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2...
/nix/store/kg3cp9b3qcxrqvqjhpfji25g1515jhj9-lua5.2-filesystem-1.7.0.2
```
