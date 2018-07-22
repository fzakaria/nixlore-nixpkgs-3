From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tesseract: split outputs
Date: Sun, 22 Jul 2018 20:58:20 +0000
Message-ID: <43973.c406896203@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973#issuecomment-406896203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43973&attempt_id=fcf31d1d-13d3-491c-93bf-afc8fec0bb40)

Attempted: tesseract

Partial log (click to expand)
```
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0zqd1jzgbr7fcnpjd2kdsmyhkq164jl-tesseract-3.05.00-dev/lib
patching script interpreter paths in /nix/store/a0zqd1jzgbr7fcnpjd2kdsmyhkq164jl-tesseract-3.05.00-dev
checking for references to /build in /nix/store/a0zqd1jzgbr7fcnpjd2kdsmyhkq164jl-tesseract-3.05.00-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zgj5gmzlhl53mcplyr336vy9bjn0xm9q-tesseract-3.05.00-man
gzipping man pages under /nix/store/zgj5gmzlhl53mcplyr336vy9bjn0xm9q-tesseract-3.05.00-man/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zgj5gmzlhl53mcplyr336vy9bjn0xm9q-tesseract-3.05.00-man
checking for references to /build in /nix/store/zgj5gmzlhl53mcplyr336vy9bjn0xm9q-tesseract-3.05.00-man...
/nix/store/79l2nwky00gg2bg58r9hqqz8vk5zrqhh-tesseract-3.05.00-bin
```
