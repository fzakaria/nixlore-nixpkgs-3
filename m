From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.3.9 -> 0.4.0
Date: Fri, 25 May 2018 07:52:39 +0000
Message-ID: <41072.c391972374@nixpkgs.nixlore.dev>
In-Reply-To: <41072@nixpkgs.nixlore.dev>
References: <41072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41072#issuecomment-391972374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41072&attempt_id=fed274b1-31a8-4754-a528-56e8cde6211a)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4kamraa37v2bdz68yy82813cia7spbmy-zathura-ps-0.2.6
shrinking /nix/store/4kamraa37v2bdz68yy82813cia7spbmy-zathura-ps-0.2.6/lib/zathura/libps.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4kamraa37v2bdz68yy82813cia7spbmy-zathura-ps-0.2.6/lib
patching script interpreter paths in /nix/store/4kamraa37v2bdz68yy82813cia7spbmy-zathura-ps-0.2.6
checking for references to /build in /nix/store/4kamraa37v2bdz68yy82813cia7spbmy-zathura-ps-0.2.6...
building '/nix/store/nj9wn0s4dakifz5a0rfgwx5zl4ibmk32-zathura-with-plugins-0.4.0.drv'...
/nix/store/zjab3h5q3sqlwkbhzpwff3impsl7bnbb-zathura-with-plugins-0.4.0
```
