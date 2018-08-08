From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.1 -> 3.1.2
Date: Wed, 08 Aug 2018 07:55:32 +0000
Message-ID: <44679.c411320266@nixpkgs.nixlore.dev>
In-Reply-To: <44679@nixpkgs.nixlore.dev>
References: <44679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44679#issuecomment-411320266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44679&attempt_id=6994101a-97d5-4e3d-a0a0-f26eabb1e050)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib/libsundials_sunlinsoldense.so.1.1.2
shrinking /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib/libsundials_sunlinsolband.so.1.1.2
shrinking /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib/libsundials_sunmatrixsparse.so.1.1.2
shrinking /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib/libsundials_sunmatrixband.so.1.1.2
shrinking /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib/libsundials_sunmatrixdense.so.1.1.2
shrinking /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib/libsundials_nvecserial.so.3.1.2
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2/lib
patching script interpreter paths in /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2
checking for references to /build in /nix/store/zq29wh1q485jal9zvclh9vqfiw0dqvks-sundials-3.1.2...
```
