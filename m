From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.3.3 -> 0.3.4
Date: Wed, 07 Nov 2018 08:10:48 +0000
Message-ID: <49823.c436539152@nixpkgs.nixlore.dev>
In-Reply-To: <49823@nixpkgs.nixlore.dev>
References: <49823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49823#issuecomment-436539152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49823&attempt_id=40485b7c-2f40-4843-ac40-37da7c95d353)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0gwk05gl6c38nfm33sm8bvdkk9l1yjx8-zathura-pdf-mupdf-0.3.4
shrinking /nix/store/0gwk05gl6c38nfm33sm8bvdkk9l1yjx8-zathura-pdf-mupdf-0.3.4/lib/zathura/libpdf-mupdf.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gwk05gl6c38nfm33sm8bvdkk9l1yjx8-zathura-pdf-mupdf-0.3.4/lib
patching script interpreter paths in /nix/store/0gwk05gl6c38nfm33sm8bvdkk9l1yjx8-zathura-pdf-mupdf-0.3.4
checking for references to /build in /nix/store/0gwk05gl6c38nfm33sm8bvdkk9l1yjx8-zathura-pdf-mupdf-0.3.4...
building '/nix/store/ii60q5kgaav1xza87ggfy4yglb5glah5-zathura-with-plugins-0.4.1.drv'...
/nix/store/14smh0hj1383nrq5k6vs9jrpvs556x3v-zathura-with-plugins-0.4.1
```
