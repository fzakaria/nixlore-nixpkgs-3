From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 20:23:16 +0000
Message-ID: <44126.c410056242@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-410056242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44126&attempt_id=e643fc70-0def-4077-b843-50dbde7ee2eb)

Attempted: opencollada

Partial log (click to expand)
```
-- Installing: /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTexture.h
-- Installing: /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWValueType.h
-- Installing: /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWVertices.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63/lib
patching script interpreter paths in /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63
checking for references to /build in /nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63...
/nix/store/wvhbv5xr0hgn55vc2c2sljk3479r6vlv-opencollada-1.6.63
```
