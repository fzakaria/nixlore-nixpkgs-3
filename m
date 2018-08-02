From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 01:24:45 +0000
Message-ID: <44126.c409775198@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-409775198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44126&attempt_id=09f09fb3-a5b7-4fc0-b5b9-04fc565afa6c)

Attempted: opencollada

Partial log (click to expand)
```
-- Installing: /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTexture.h
-- Installing: /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWValueType.h
-- Installing: /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWVertices.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63/lib
patching script interpreter paths in /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63
checking for references to /build in /nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63...
/nix/store/yf2v0cs1dqxh7kvqabih9zh649bdyyn3-opencollada-1.6.63
```
