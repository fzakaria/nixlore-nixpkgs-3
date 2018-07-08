From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.14 -> 1.0.15
Date: Sun, 08 Jul 2018 00:51:33 +0000
Message-ID: <43162.c403253094@nixpkgs.nixlore.dev>
In-Reply-To: <43162@nixpkgs.nixlore.dev>
References: <43162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43162#issuecomment-403253094
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43162&attempt_id=a3bdd4c3-1a6e-455c-af60-86321de43eba)

Attempted: scantailor-advanced

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xxd1f3d73gxyhvfxlci37a3lvdc0823f-scantailor-advanced-1.0.15
shrinking /nix/store/xxd1f3d73gxyhvfxlci37a3lvdc0823f-scantailor-advanced-1.0.15/bin/scantailor
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxd1f3d73gxyhvfxlci37a3lvdc0823f-scantailor-advanced-1.0.15/bin
patching script interpreter paths in /nix/store/xxd1f3d73gxyhvfxlci37a3lvdc0823f-scantailor-advanced-1.0.15
checking for references to /build in /nix/store/xxd1f3d73gxyhvfxlci37a3lvdc0823f-scantailor-advanced-1.0.15...
postPatchMkspecs
postPatchMkspecs
/nix/store/xxd1f3d73gxyhvfxlci37a3lvdc0823f-scantailor-advanced-1.0.15
```
