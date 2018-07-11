From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.13 -> 0.01.14
Date: Wed, 11 Jul 2018 08:56:34 +0000
Message-ID: <43330.c404095953@nixpkgs.nixlore.dev>
In-Reply-To: <43330@nixpkgs.nixlore.dev>
References: <43330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43330#issuecomment-404095953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43330&attempt_id=834598ee-3c12-4076-87b1-a6d0bd9aa896)

Attempted: pagemon

Partial log (click to expand)
```
cp pagemon.8.gz /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14
shrinking /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14/bin/pagemon
gzipping man pages under /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14/bin
patching script interpreter paths in /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14
checking for references to /build in /nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14...
/nix/store/ynarqgs3l83p92f8papdg83j39lr6rv5-pagemon-0.01.14
```
