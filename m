From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180809 -> 20181024
Date: Fri, 09 Nov 2018 19:34:12 +0000
Message-ID: <50055.c437470680@nixpkgs.nixlore.dev>
In-Reply-To: <50055@nixpkgs.nixlore.dev>
References: <50055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50055#issuecomment-437470680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50055&attempt_id=67ff1c9e-f918-4f63-b928-e267aa8596bf)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/svmnlcki0gi4zadayhyh9wadaskcy7f7-libdwarf-20181024
shrinking /nix/store/svmnlcki0gi4zadayhyh9wadaskcy7f7-libdwarf-20181024/lib/libdwarf.so.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svmnlcki0gi4zadayhyh9wadaskcy7f7-libdwarf-20181024/lib
patching script interpreter paths in /nix/store/svmnlcki0gi4zadayhyh9wadaskcy7f7-libdwarf-20181024
checking for references to /build in /nix/store/svmnlcki0gi4zadayhyh9wadaskcy7f7-libdwarf-20181024...
/nix/store/svmnlcki0gi4zadayhyh9wadaskcy7f7-libdwarf-20181024
```
