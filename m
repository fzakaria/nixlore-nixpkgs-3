From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.4 -> 3.0.5
Date: Thu, 31 May 2018 09:51:08 +0000
Message-ID: <41302.c393478176@nixpkgs.nixlore.dev>
In-Reply-To: <41302@nixpkgs.nixlore.dev>
References: <41302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41302#issuecomment-393478176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41302&attempt_id=9f5504f2-6e10-438f-8058-74aed4cbf97c)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5
shrinking /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5/bin/bison
gzipping man pages under /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5/lib  /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5/bin
patching script interpreter paths in /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5
/nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5...
/nix/store/2a4k39zx040b51z4fx6hcwdl5szba7s6-bison-3.0.5
```
