From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fix zathura on stable 17.09
Date: Tue, 27 Feb 2018 19:59:59 +0000
Message-ID: <35880.c369006826@nixpkgs.nixlore.dev>
In-Reply-To: <35880@nixpkgs.nixlore.dev>
References: <35880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35880#issuecomment-369006826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35880&attempt_id=f44a351a-4bd9-40ad-8b36-655a04f39ce9)

Partial log (click to expand)
```
installing desktop file
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3xlbmq9z4b4hy4xpk1f6w537ljh9hmx2-zathura-pdf-mupdf-0.3.2
shrinking /nix/store/3xlbmq9z4b4hy4xpk1f6w537ljh9hmx2-zathura-pdf-mupdf-0.3.2/lib/pdf.so
stripping (with flags -S) in /nix/store/3xlbmq9z4b4hy4xpk1f6w537ljh9hmx2-zathura-pdf-mupdf-0.3.2/lib
patching script interpreter paths in /nix/store/3xlbmq9z4b4hy4xpk1f6w537ljh9hmx2-zathura-pdf-mupdf-0.3.2
checking for references to /build in /nix/store/3xlbmq9z4b4hy4xpk1f6w537ljh9hmx2-zathura-pdf-mupdf-0.3.2...
building '/nix/store/fkfygksjv8sd0z2z3ayg60ii4vw89waq-zathura-with-plugins-0.3.8.drv'...
/nix/store/0yyf2nl3w5kdmwirb9p4j0316piwahxm-zathura-with-plugins-0.3.8
```
