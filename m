From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180129 -> 20180527
Date: Sun, 08 Jul 2018 06:34:03 +0000
Message-ID: <43188.c403266080@nixpkgs.nixlore.dev>
In-Reply-To: <43188@nixpkgs.nixlore.dev>
References: <43188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43188#issuecomment-403266080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43188&attempt_id=e91ca94a-e101-44b3-8c01-3354efba8d8a)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vabd72izxsgy385fbmnhwhck9lmma9hj-libdwarf-20180527
shrinking /nix/store/vabd72izxsgy385fbmnhwhck9lmma9hj-libdwarf-20180527/lib/libdwarf.so.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vabd72izxsgy385fbmnhwhck9lmma9hj-libdwarf-20180527/lib
patching script interpreter paths in /nix/store/vabd72izxsgy385fbmnhwhck9lmma9hj-libdwarf-20180527
checking for references to /build in /nix/store/vabd72izxsgy385fbmnhwhck9lmma9hj-libdwarf-20180527...
/nix/store/vabd72izxsgy385fbmnhwhck9lmma9hj-libdwarf-20180527
```
