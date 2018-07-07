From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcrack: init 0.16
Date: Sat, 07 Jul 2018 16:09:41 +0000
Message-ID: <43144.c403225867@nixpkgs.nixlore.dev>
In-Reply-To: <43144@nixpkgs.nixlore.dev>
References: <43144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43144#issuecomment-403225867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43144&attempt_id=98c67f71-5ca4-45fa-a07e-66b6f5396b94)

Attempted: pdfcrack

Partial log (click to expand)
```
gcc -Wall -Wextra -D_FILE_OFFSET_BITS=64 -D_LARGEFILE64_SOURCE -O3 -g   -o pdfcrack main.o sha256.o rc4.o md5.o pdfcrack.o pdfparser.o passwords.o common.o benchmark.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ckb3vcsfd737jbxsv1zp2c1s7sf6ng19-pdfcrack-0.16
shrinking /nix/store/ckb3vcsfd737jbxsv1zp2c1s7sf6ng19-pdfcrack-0.16/bin/pdfcrack
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckb3vcsfd737jbxsv1zp2c1s7sf6ng19-pdfcrack-0.16/bin
patching script interpreter paths in /nix/store/ckb3vcsfd737jbxsv1zp2c1s7sf6ng19-pdfcrack-0.16
checking for references to /build in /nix/store/ckb3vcsfd737jbxsv1zp2c1s7sf6ng19-pdfcrack-0.16...
/nix/store/ckb3vcsfd737jbxsv1zp2c1s7sf6ng19-pdfcrack-0.16
```
