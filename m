From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx86emu: 1.14 -> 2.0
Date: Wed, 08 Aug 2018 20:58:53 +0000
Message-ID: <44757.c411550245@nixpkgs.nixlore.dev>
In-Reply-To: <44757@nixpkgs.nixlore.dev>
References: <44757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44757#issuecomment-411550245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44757&attempt_id=4b86dc03-5095-4d3b-8802-77bdd459c661)

Attempted: libx86emu

Partial log (click to expand)
```
ln -snf libx86emu.so.2 /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0/lib/libx86emu.so
install -m 644 -D include/x86emu.h /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0//include/x86emu.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0
shrinking /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0/lib/libx86emu.so.2.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0/lib
patching script interpreter paths in /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0
checking for references to /build in /nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0...
/nix/store/q1rvhijac6fq5ibvp4589dabf9s3lx81-libx86emu-2.0
```
