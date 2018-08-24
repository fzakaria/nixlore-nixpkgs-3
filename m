From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: init at 1.0.5
Date: Fri, 24 Aug 2018 02:32:28 +0000
Message-ID: <45361.c415632632@nixpkgs.nixlore.dev>
In-Reply-To: <45361@nixpkgs.nixlore.dev>
References: <45361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45361#issuecomment-415632632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45361&attempt_id=22f957de-9cac-4fd7-804f-db9fb6cb262f)

Attempted: wabt

Partial log (click to expand)
```
shrinking /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5/bin/wasm-opcodecnt
shrinking /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5/bin/wasm2c
shrinking /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5/bin/wasm2wat
shrinking /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5/bin/wast2json
shrinking /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5/bin/wat2wasm
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5/bin
patching script interpreter paths in /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5
checking for references to /build in /nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5...
/nix/store/mrnqq1rcqgylb31n2y7kir1wqih5wvs9-wabt-1.0.5
```
