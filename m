From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: Drop CVE-2018-9918.patch
Date: Fri, 05 Oct 2018 22:27:45 +0000
Message-ID: <47935.c427515376@nixpkgs.nixlore.dev>
In-Reply-To: <47935@nixpkgs.nixlore.dev>
References: <47935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47935#issuecomment-427515376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47935&attempt_id=42ca02c8-a726-409b-8e70-ee583947b0d7)

Attempted: qpdf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1
shrinking /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1/bin/zlib-flate
shrinking /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1/bin/qpdf
shrinking /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1/lib/libqpdf.so.21.2.1
gzipping man pages under /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1/lib  /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1/bin
patching script interpreter paths in /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1
checking for references to /build in /nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1...
/nix/store/digg23sh8q3g5ckixakcyh9q7m5g6snv-qpdf-8.2.1
```
