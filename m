From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost168: init
Date: Wed, 22 Aug 2018 16:01:54 +0000
Message-ID: <45468.c415085622@nixpkgs.nixlore.dev>
In-Reply-To: <45468@nixpkgs.nixlore.dev>
References: <45468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45468#issuecomment-415085622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45468&attempt_id=f91cc7cd-ade3-40e0-84e1-8b19255731b3)

Attempted: boost168

Partial log (click to expand)
```
shrinking /nix/store/yhfbqid175v9c6qj1rzsnrxkrqj89p8f-boost-1.68_0/lib/libboost_coroutine.so.1.68.0
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/yhfbqid175v9c6qj1rzsnrxkrqj89p8f-boost-1.68_0/lib
patching script interpreter paths in /nix/store/yhfbqid175v9c6qj1rzsnrxkrqj89p8f-boost-1.68_0
checking for references to /build in /nix/store/yhfbqid175v9c6qj1rzsnrxkrqj89p8f-boost-1.68_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/gbd05wv5divky405jnbvr5ws9y84m89j-boost-1.68_0-dev
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gbd05wv5divky405jnbvr5ws9y84m89j-boost-1.68_0-dev
checking for references to /build in /nix/store/gbd05wv5divky405jnbvr5ws9y84m89j-boost-1.68_0-dev...
/nix/store/yhfbqid175v9c6qj1rzsnrxkrqj89p8f-boost-1.68_0
```
