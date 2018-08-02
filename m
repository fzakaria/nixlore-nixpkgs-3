From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 20:26:42 +0000
Message-ID: <44126.c410057206@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-410057206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44126&attempt_id=169c8c02-a1c4-4c1b-9ec6-bb4477aa5ad3)

Attempted: opencollada

Partial log (click to expand)
```
-- Installing: /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTechnique.h
-- Installing: /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTechniqueFX.h
-- Installing: /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTexture.h
-- Installing: /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWValueType.h
-- Installing: /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWVertices.h
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63/lib
patching script interpreter paths in /nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63
/nix/store/k0zg0yxl1jic228x9a1j5lbrbzzydy3w-opencollada-1.6.63
```
