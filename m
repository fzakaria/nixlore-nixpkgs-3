From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180527 -> 20180809
Date: Fri, 17 Aug 2018 06:17:22 +0000
Message-ID: <45194.c413768824@nixpkgs.nixlore.dev>
In-Reply-To: <45194@nixpkgs.nixlore.dev>
References: <45194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45194#issuecomment-413768824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45194&attempt_id=fa8a5d6f-dae9-456f-9339-7b7bcdd991a7)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4sv387czc6nhi7mij4r853dgn2d9h7v3-libdwarf-20180809
shrinking /nix/store/4sv387czc6nhi7mij4r853dgn2d9h7v3-libdwarf-20180809/lib/libdwarf.so.1
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sv387czc6nhi7mij4r853dgn2d9h7v3-libdwarf-20180809/lib
patching script interpreter paths in /nix/store/4sv387czc6nhi7mij4r853dgn2d9h7v3-libdwarf-20180809
checking for references to /build in /nix/store/4sv387czc6nhi7mij4r853dgn2d9h7v3-libdwarf-20180809...
/nix/store/4sv387czc6nhi7mij4r853dgn2d9h7v3-libdwarf-20180809
```
