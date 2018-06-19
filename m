From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.engrampa: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 22:17:51 +0000
Message-ID: <42281.c398564152@nixpkgs.nixlore.dev>
In-Reply-To: <42281@nixpkgs.nixlore.dev>
References: <42281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42281#issuecomment-398564152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42281&attempt_id=a1b75b7a-70d6-4c33-ad72-ecd60d05aaf4)

Attempted: mate.engrampa

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1
shrinking /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/libexec/engrampa/.rpm2cpio-wrapped
shrinking /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/libexec/.engrampa-server-wrapped
shrinking /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/bin/.engrampa-wrapped
shrinking /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/lib/caja/extensions-2.0/libcaja-engrampa.so
gzipping man pages under /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/lib  /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/libexec  /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1/bin
patching script interpreter paths in /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1
checking for references to /build in /nix/store/fk4bvvss8ciiw13halc37x6a4dpji36y-engrampa-1.20.1...
```
