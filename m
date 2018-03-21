From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luafilesystem: 1.6.3 -> 1.7.0.2
Date: Wed, 21 Mar 2018 01:25:56 +0000
Message-ID: <37500.c374810743@nixpkgs.nixlore.dev>
In-Reply-To: <37500@nixpkgs.nixlore.dev>
References: <37500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37500#issuecomment-374810743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37500&attempt_id=13e834d4-1a2d-4529-9faf-db4c880e0ddb)

Attempted: lua52Packages.luafilesystem

Partial log (click to expand)
```
mkdir -p /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2/lib/lua/5.2
cp src/lfs.so /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2/lib/lua/5.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2
shrinking /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2/lib/lua/5.2/lfs.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2/lib
patching script interpreter paths in /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2
checking for references to /build in /nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2...
/nix/store/y795b0fcyxz88a7i6kka9jsj0kk2b5jq-lua5.2-filesystem-1.7.0.2
```
