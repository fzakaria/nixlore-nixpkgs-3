From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost168: init
Date: Wed, 22 Aug 2018 15:59:08 +0000
Message-ID: <45468.c415084641@nixpkgs.nixlore.dev>
In-Reply-To: <45468@nixpkgs.nixlore.dev>
References: <45468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45468#issuecomment-415084641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45468&attempt_id=b29958a3-73a9-450e-9b10-12384891af29)

Attempted: boost168

Partial log (click to expand)
```
shrinking /nix/store/rlpc667j47am71fg6sq5sf24pysr42d4-boost-1.68_0/lib/libboost_atomic.so.1.68.0
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/rlpc667j47am71fg6sq5sf24pysr42d4-boost-1.68_0/lib
patching script interpreter paths in /nix/store/rlpc667j47am71fg6sq5sf24pysr42d4-boost-1.68_0
checking for references to /build in /nix/store/rlpc667j47am71fg6sq5sf24pysr42d4-boost-1.68_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/vi89w468zqqk8mh2qkkcag39lfd81ff3-boost-1.68_0-dev
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vi89w468zqqk8mh2qkkcag39lfd81ff3-boost-1.68_0-dev
checking for references to /build in /nix/store/vi89w468zqqk8mh2qkkcag39lfd81ff3-boost-1.68_0-dev...
/nix/store/rlpc667j47am71fg6sq5sf24pysr42d4-boost-1.68_0
```
