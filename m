From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grisbi: 1.0.2 -> 1.0.4
Date: Wed, 04 Jul 2018 09:02:17 +0000
Message-ID: <43009.c402414376@nixpkgs.nixlore.dev>
In-Reply-To: <43009@nixpkgs.nixlore.dev>
References: <43009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43009#issuecomment-402414376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43009&attempt_id=e74e6e63-9314-4cf6-af9d-d254ad7b2d60)

Attempted: grisbi

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4/bin/grisbi
shrinking RPATHs of ELF executables and libraries in /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4
shrinking /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4/bin/.grisbi-wrapped
gzipping man pages under /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4/bin
patching script interpreter paths in /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4
checking for references to /build in /nix/store/x56m098dw3lab832mnzy6r9aain2xiiv-grisbi-1.0.4...
```
