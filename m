From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-file-utils: use patch for font media type
Date: Sat, 17 Nov 2018 13:26:35 +0000
Message-ID: <50493.c439616886@nixpkgs.nixlore.dev>
In-Reply-To: <50493@nixpkgs.nixlore.dev>
References: <50493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50493#issuecomment-439616886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50493&attempt_id=ee518cf9-db7d-4381-baba-0ffa3bec8a06)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vwcii22c2pmk0vvmyw8nabbar2p7n8wv-zathura-pdf-mupdf-0.3.4
shrinking /nix/store/vwcii22c2pmk0vvmyw8nabbar2p7n8wv-zathura-pdf-mupdf-0.3.4/lib/zathura/libpdf-mupdf.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwcii22c2pmk0vvmyw8nabbar2p7n8wv-zathura-pdf-mupdf-0.3.4/lib
patching script interpreter paths in /nix/store/vwcii22c2pmk0vvmyw8nabbar2p7n8wv-zathura-pdf-mupdf-0.3.4
checking for references to /build in /nix/store/vwcii22c2pmk0vvmyw8nabbar2p7n8wv-zathura-pdf-mupdf-0.3.4...
building '/nix/store/ixmav1jcxh2h20h54fyljkp1cy4mvkqs-zathura-with-plugins-0.4.1.drv'...
/nix/store/5qgxxqnnpfxprimf4yvg2s9n2wrz84h8-zathura-with-plugins-0.4.1
```
