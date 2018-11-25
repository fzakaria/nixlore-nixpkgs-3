From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract_4: 4.00.00alpha-git-20170410 -> 4.0.0
Date: Sun, 25 Nov 2018 00:13:57 +0000
Message-ID: <51000.c441405440@nixpkgs.nixlore.dev>
In-Reply-To: <51000@nixpkgs.nixlore.dev>
References: <51000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51000#issuecomment-441405440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51000&attempt_id=00018d82-0de1-4774-badd-1e04f4777a7b)

Attempted: tesseract_4

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0
shrinking /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0/lib/libtesseract.so.4.0.0
shrinking /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0/bin/tesseract
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0/lib  /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0/bin
patching script interpreter paths in /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0
checking for references to /build in /nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0...
/nix/store/85y94l3rzim9943kwp9yli9vqi95wasy-tesseract-4.0.0
```
