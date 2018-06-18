From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: make tessdata a fixed output derivation
Date: Mon, 18 Jun 2018 21:57:55 +0000
Message-ID: <41227.c398208852@nixpkgs.nixlore.dev>
In-Reply-To: <41227@nixpkgs.nixlore.dev>
References: <41227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41227#issuecomment-398208852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41227&attempt_id=c92aee7d-5671-41fe-9771-05843f095920)

Attempted: tesseract

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00
shrinking /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00/bin/tesseract
shrinking /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00/lib/libtesseract.so.3.0.5
gzipping man pages under /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00/lib  /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00/bin
patching script interpreter paths in /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00
checking for references to /build in /nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00...
/nix/store/qfxjh79qsdd4b68f8vsa4mg4j1bk2g2g-tesseract-3.05.00
```
