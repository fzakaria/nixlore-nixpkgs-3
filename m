From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-blosc: 1.11.3 -> 1.14.3
Date: Thu, 14 Jun 2018 19:55:20 +0000
Message-ID: <42036.c397418770@nixpkgs.nixlore.dev>
In-Reply-To: <42036@nixpkgs.nixlore.dev>
References: <42036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42036#issuecomment-397418770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42036&attempt_id=298e632f-c901-478f-8113-00b1c02d4f9c)

Attempted: c-blosc

Partial log (click to expand)
```
-- Installing: /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3/lib/libblosc.so
-- Installing: /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3/lib/libblosc.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3
shrinking /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3/lib/libblosc.so.1.14.3
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3/lib
patching script interpreter paths in /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3
checking for references to /build in /nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3...
/nix/store/f9ndmkqp9kyrn4cghaalk0j6wnrm9zs1-c-blosc-1.14.3
```
