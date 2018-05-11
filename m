From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cava: 0.6.0 -> 0.6.1
Date: Fri, 11 May 2018 16:53:49 +0000
Message-ID: <40372.c388421755@nixpkgs.nixlore.dev>
In-Reply-To: <40372@nixpkgs.nixlore.dev>
References: <40372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40372#issuecomment-388421755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40372&attempt_id=9752458f-9c7b-4619-ac98-eb3a92dc2d8b)

Attempted: cava

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1
shrinking /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1/lib/libiniparser.so.4.0.0
shrinking /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1/bin/cava
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1/lib  /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1/bin
patching script interpreter paths in /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1
checking for references to /build in /nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1...
/nix/store/vgyd88qajn21azx58dlgz6yqkkxdrjg2-cava-0.6.1
```
