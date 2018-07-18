From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 16:24:29 +0000
Message-ID: <43745.c405991728@nixpkgs.nixlore.dev>
In-Reply-To: <43745@nixpkgs.nixlore.dev>
References: <43745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43745#issuecomment-405991728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43745&attempt_id=41e7cc65-d4bd-4e53-8e9b-33fe0d23a8e3)

Attempted: npth

Partial log (click to expand)
```
make[1]: Leaving directory '/build/npth-1.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6
shrinking /nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6/lib/libnpth.so.0.1.2
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6/lib  /nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6/bin
patching script interpreter paths in /nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6
/nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6/bin/npth-config: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6...
/nix/store/f4m53qv0qrzsg80gdb3f16qcnbk5v8c7-npth-1.6
```
