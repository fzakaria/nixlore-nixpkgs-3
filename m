From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfilezilla: 0.12.3 -> 0.13.0
Date: Sat, 21 Jul 2018 23:14:04 +0000
Message-ID: <43933.c406829310@nixpkgs.nixlore.dev>
In-Reply-To: <43933@nixpkgs.nixlore.dev>
References: <43933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43933#issuecomment-406829310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43933&attempt_id=a6cd7c8c-e362-44e0-a468-ae02d9c4d69b)

Attempted: libfilezilla

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libfilezilla-0.13.0/tests'
make[1]: Leaving directory '/build/libfilezilla-0.13.0/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4y1liqprrzl8pksjbrbv08jcgkvqpzgn-libfilezilla-0.13.0
shrinking /nix/store/4y1liqprrzl8pksjbrbv08jcgkvqpzgn-libfilezilla-0.13.0/lib/libfilezilla.so.0.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4y1liqprrzl8pksjbrbv08jcgkvqpzgn-libfilezilla-0.13.0/lib
patching script interpreter paths in /nix/store/4y1liqprrzl8pksjbrbv08jcgkvqpzgn-libfilezilla-0.13.0
checking for references to /build in /nix/store/4y1liqprrzl8pksjbrbv08jcgkvqpzgn-libfilezilla-0.13.0...
/nix/store/4y1liqprrzl8pksjbrbv08jcgkvqpzgn-libfilezilla-0.13.0
```
