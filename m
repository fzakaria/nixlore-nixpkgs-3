From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: set -Wno-error=attributes for gcc8
Date: Sun, 13 May 2018 11:13:55 +0000
Message-ID: <40431.c388619171@nixpkgs.nixlore.dev>
In-Reply-To: <40431@nixpkgs.nixlore.dev>
References: <40431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40431#issuecomment-388619171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40431&attempt_id=7bb1efa3-7560-4583-ac6e-ba26cdb4493e)

Attempted: nasm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03
shrinking /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03/bin/ndisasm
shrinking /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03/bin/nasm
gzipping man pages under /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03/share/man/
strip is /nix/store/ks7k1wdljx2knaayzr528cwbj6v970km-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03/bin
patching script interpreter paths in /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03
checking for references to /build in /nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03...
/nix/store/qxgqhv0848nzc7i0n225p4qjcf9kv7lb-nasm-2.13.03
```
