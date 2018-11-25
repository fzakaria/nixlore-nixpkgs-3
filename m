From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract_4: 4.00.00alpha-git-20170410 -> 4.0.0
Date: Sun, 25 Nov 2018 00:09:45 +0000
Message-ID: <51000.c441405239@nixpkgs.nixlore.dev>
In-Reply-To: <51000@nixpkgs.nixlore.dev>
References: <51000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51000#issuecomment-441405239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51000&attempt_id=a6b64aae-b962-4c1b-a0b8-db9d99a3aa00)

Attempted: tesseract_4

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0
shrinking /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0/bin/tesseract
shrinking /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0/lib/libtesseract.so.4.0.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0/lib  /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0/bin
patching script interpreter paths in /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0
checking for references to /build in /nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0...
/nix/store/zdi1nbxq4xil1dmajq86n274lzw24lik-tesseract-4.0.0
```
