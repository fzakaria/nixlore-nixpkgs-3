From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: make tessdata a fixed output derivation
Date: Mon, 18 Jun 2018 21:44:58 +0000
Message-ID: <41227.c398205735@nixpkgs.nixlore.dev>
In-Reply-To: <41227@nixpkgs.nixlore.dev>
References: <41227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41227#issuecomment-398205735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41227&attempt_id=21564b9b-3d6c-4ca3-a955-e3741a217776)

Attempted: tesseract

Partial log (click to expand)
```
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c -m 644 unicharambigs.5 unicharset.5 '/nix/store/srkj7qqvj89lflv9pfbl6bl75zrzyjix-tesseract-3.05.00/share/man/man5'
make[2]: Leaving directory '/private/tmp/nix-build-tesseract-3.05.00.drv-0/source/doc'
make[1]: Leaving directory '/private/tmp/nix-build-tesseract-3.05.00.drv-0/source/doc'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/srkj7qqvj89lflv9pfbl6bl75zrzyjix-tesseract-3.05.00/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/srkj7qqvj89lflv9pfbl6bl75zrzyjix-tesseract-3.05.00/lib  /nix/store/srkj7qqvj89lflv9pfbl6bl75zrzyjix-tesseract-3.05.00/bin
patching script interpreter paths in /nix/store/srkj7qqvj89lflv9pfbl6bl75zrzyjix-tesseract-3.05.00
/nix/store/srkj7qqvj89lflv9pfbl6bl75zrzyjix-tesseract-3.05.00
```
