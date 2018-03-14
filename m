From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Wed, 14 Mar 2018 21:36:38 +0000
Message-ID: <37025.c373183074@nixpkgs.nixlore.dev>
In-Reply-To: <37025@nixpkgs.nixlore.dev>
References: <37025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37025#issuecomment-373183074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37025&attempt_id=5389c025-181b-4a21-a441-88d205b6b388)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129
shrinking /nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129/lib/libdwarf.so.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129/lib
patching script interpreter paths in /nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129
checking for references to /build in /nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129...
/nix/store/23437y6s20qdgdr5vqbwk94dizqibwni-libdwarf-20180129
```
