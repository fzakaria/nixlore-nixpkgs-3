From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 20:21:35 +0000
Message-ID: <44126.c410055743@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-410055743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44126&attempt_id=59eb25bc-61d2-46c1-9f23-5ed687e4c15e)

Attempted: opencollada

Partial log (click to expand)
```
-- Installing: /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTexture.h
-- Installing: /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWValueType.h
-- Installing: /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWVertices.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63/lib
patching script interpreter paths in /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63
checking for references to /build in /nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63...
/nix/store/kr8aq34jiqz7mf5lskcyikbfw3c64r7p-opencollada-1.6.63
```
