From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.5 -> 2.6
Date: Mon, 07 May 2018 11:53:33 +0000
Message-ID: <40109.c387041478@nixpkgs.nixlore.dev>
In-Reply-To: <40109@nixpkgs.nixlore.dev>
References: <40109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40109#issuecomment-387041478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40109&attempt_id=d2034d92-fad4-4563-8221-e1fa428fb84c)

Attempted: fossil

Partial log (click to expand)
```
mkdir -p /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6/bin
mv fossil /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6
shrinking /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6/bin/fossil
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6/bin
patching script interpreter paths in /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6
checking for references to /build in /nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6...
/nix/store/by0my4ix1gpichp15gf3i8w3fgfxmsrc-fossil-2.6
```
