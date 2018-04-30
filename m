From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Mon, 30 Apr 2018 19:06:23 +0000
Message-ID: <39742.c385497652@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-385497652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=87818db7-da40-4598-8020-956bc565afe4)

Attempted: poppler_utils

Partial log (click to expand)
```
gzipping man pages under /nix/store/k4ir4j8s5skczlgnscf0gfvxp1kpv2ll-poppler-utils-0.64.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4ir4j8s5skczlgnscf0gfvxp1kpv2ll-poppler-utils-0.64.0/lib  /nix/store/k4ir4j8s5skczlgnscf0gfvxp1kpv2ll-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/k4ir4j8s5skczlgnscf0gfvxp1kpv2ll-poppler-utils-0.64.0
checking for references to /build in /nix/store/k4ir4j8s5skczlgnscf0gfvxp1kpv2ll-poppler-utils-0.64.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/qp5ndz58nw6jwgixyzj0cq061sak0kh0-poppler-utils-0.64.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp5ndz58nw6jwgixyzj0cq061sak0kh0-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/qp5ndz58nw6jwgixyzj0cq061sak0kh0-poppler-utils-0.64.0-dev
checking for references to /build in /nix/store/qp5ndz58nw6jwgixyzj0cq061sak0kh0-poppler-utils-0.64.0-dev...
```
