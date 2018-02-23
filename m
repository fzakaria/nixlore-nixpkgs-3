From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mupdf: bump to 1.12.0, apply CVE patch, add darwin support
Date: Fri, 23 Feb 2018 19:18:18 +0000
Message-ID: <35417.c368111546@nixpkgs.nixlore.dev>
In-Reply-To: <35417@nixpkgs.nixlore.dev>
References: <35417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35417#issuecomment-368111546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35417&attempt_id=93143175-d66c-468e-b82a-fce8b0013691)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/82pw3dsvjmhm3qlvsdkbacdq2iajd2rd-mupdf-1.12.0
checking for references to /tmp/nix-build-mupdf-1.12.0.drv-0 in /nix/store/82pw3dsvjmhm3qlvsdkbacdq2iajd2rd-mupdf-1.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/s77sz4mbl216wlp705q7ji1qp258gnip-mupdf-1.12.0-man
gzipping man pages under /nix/store/s77sz4mbl216wlp705q7ji1qp258gnip-mupdf-1.12.0-man/share/man/
patching script interpreter paths in /nix/store/s77sz4mbl216wlp705q7ji1qp258gnip-mupdf-1.12.0-man
checking for references to /tmp/nix-build-mupdf-1.12.0.drv-0 in /nix/store/s77sz4mbl216wlp705q7ji1qp258gnip-mupdf-1.12.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/zs30z55isqrybc1mgv2zc3blwc86i5vm-mupdf-1.12.0-doc
patching script interpreter paths in /nix/store/zs30z55isqrybc1mgv2zc3blwc86i5vm-mupdf-1.12.0-doc
checking for references to /tmp/nix-build-mupdf-1.12.0.drv-0 in /nix/store/zs30z55isqrybc1mgv2zc3blwc86i5vm-mupdf-1.12.0-doc...
/nix/store/99bip9m9ygpmgr4sdkdsjlki4mj3lyjx-mupdf-1.12.0-bin
```
