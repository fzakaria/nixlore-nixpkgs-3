From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luafilesystem: 1.6.3 -> 1.7.0.2
Date: Tue, 20 Mar 2018 23:03:32 +0000
Message-ID: <37500.c374786825@nixpkgs.nixlore.dev>
In-Reply-To: <37500@nixpkgs.nixlore.dev>
References: <37500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37500#issuecomment-374786825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37500&attempt_id=7cabc089-b03b-463a-a181-24591a498c9a)

Attempted: lua52Packages.luafilesystem

Partial log (click to expand)
```

installing
install flags: install SHELL=/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash PREFIX=\$\(out\) LUA_LIBDIR=\$\(out\)/lib/lua/5.2 LUA_INC=-I/nix/store/x07asxaa1m2giq1dlwqk5a5rmvqjm0mm-lua-5.2.3/include
mkdir -p /nix/store/ddsylxdpb7cjkdnl0m4vwjhf0bgvmv0g-lua5.2-filesystem-1.7.0.2/lib/lua/5.2
cp src/lfs.so /nix/store/ddsylxdpb7cjkdnl0m4vwjhf0bgvmv0g-lua5.2-filesystem-1.7.0.2/lib/lua/5.2
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddsylxdpb7cjkdnl0m4vwjhf0bgvmv0g-lua5.2-filesystem-1.7.0.2/lib
patching script interpreter paths in /nix/store/ddsylxdpb7cjkdnl0m4vwjhf0bgvmv0g-lua5.2-filesystem-1.7.0.2
/nix/store/ddsylxdpb7cjkdnl0m4vwjhf0bgvmv0g-lua5.2-filesystem-1.7.0.2
```
