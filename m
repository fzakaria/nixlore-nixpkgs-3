From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Wrap with nix-env in PATH
Date: Wed, 28 Nov 2018 05:47:32 +0000
Message-ID: <51165.c442327955@nixpkgs.nixlore.dev>
In-Reply-To: <51165@nixpkgs.nixlore.dev>
References: <51165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51165#issuecomment-442327955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51165&attempt_id=d2bfb9b9-6d96-4221-b53e-c3d41468d6b4)

Attempted: nix-index

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2
shrinking /nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2/bin/nix-locate
shrinking /nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2/bin/.nix-index-wrapped
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2/bin
patching script interpreter paths in /nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2
/nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2/etc/profile.d/command-not-found.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2...
/nix/store/ipj75mk3da0piqs8x9kgxd14bll7nyix-nix-index-0.1.2
```
