From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix Xpdf on darwin
Date: Thu, 01 Mar 2018 17:39:02 +0000
Message-ID: <36177.c369670023@nixpkgs.nixlore.dev>
In-Reply-To: <36177@nixpkgs.nixlore.dev>
References: <36177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36177#issuecomment-369670023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36177&attempt_id=8c353eda-26e1-4fc8-8ae2-5a2220d60fc8)

Partial log (click to expand)
```
shrinking /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00/bin/pdftohtml
shrinking /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00/bin/pdftotext
shrinking /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00/bin/pdftops
gzipping man pages under /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00/bin
patching script interpreter paths in /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00
checking for references to /build in /nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00...
postPatchMkspecs
/nix/store/6f6jnnpvj312kjyk0dgccbs9a5y99687-xpdf-4.00
```
