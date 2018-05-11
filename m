From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.0 -> 3.1.1
Date: Fri, 11 May 2018 06:51:26 +0000
Message-ID: <40317.c388277208@nixpkgs.nixlore.dev>
In-Reply-To: <40317@nixpkgs.nixlore.dev>
References: <40317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40317#issuecomment-388277208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40317&attempt_id=0f28cf57-6d78-4028-a286-8ba5382d70ae)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib/libsundials_sunmatrixband.so.1.1.1
shrinking /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib/libsundials_sunlinsolpcg.so.1.1.1
shrinking /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib/libsundials_sunlinsolband.so.1.1.1
shrinking /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib/libsundials_sunmatrixdense.so.1.1.1
shrinking /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib/libsundials_ida.so.3.1.1
shrinking /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib/libsundials_arkode.so.2.1.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1/lib
patching script interpreter paths in /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1
checking for references to /build in /nix/store/fkdjdcj8ydq78an3dxgg2ppalahccla5-sundials-3.1.1...
```
