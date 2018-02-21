From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.19 -> 8.13.20
Date: Wed, 21 Feb 2018 23:46:30 +0000
Message-ID: <35302.c367517539@nixpkgs.nixlore.dev>
In-Reply-To: <35302@nixpkgs.nixlore.dev>
References: <35302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35302#issuecomment-367517539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35302&attempt_id=4b2aefc6-eca5-440d-9e1b-72ca388e6e2b)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20/doc to /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20
shrinking /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20/bin/abcm2ps
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20/bin
patching script interpreter paths in /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20
checking for references to /build in /nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20...
/nix/store/zi8gqkh7qqv51vmk0zn5p9n3ys55gpl0-abcm2ps-8.13.20
```
