From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Thu, 02 Aug 2018 01:54:35 +0000
Message-ID: <44126.c409779970@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-409779970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44126&attempt_id=b5a9719c-08e2-479a-9a82-6e7bc8011b71)

Attempted: opencollada

Partial log (click to expand)
```
-- Installing: /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWTexture.h
-- Installing: /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWValueType.h
-- Installing: /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63/include/opencollada/COLLADAStreamWriter/COLLADASWVertices.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63/lib
patching script interpreter paths in /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63
checking for references to /build in /nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63...
/nix/store/nsn4v9aky0qgz2n6spr6bn9dcfkwn4cc-opencollada-1.6.63
```
