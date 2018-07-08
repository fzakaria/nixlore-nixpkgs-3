From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180129 -> 20180527
Date: Sun, 08 Jul 2018 06:33:00 +0000
Message-ID: <43188.c403266045@nixpkgs.nixlore.dev>
In-Reply-To: <43188@nixpkgs.nixlore.dev>
References: <43188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43188#issuecomment-403266045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43188&attempt_id=8db014de-1925-4c6f-a964-a3e83657a740)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sdklf7331qsnjjw3y638jswddnfgnmrx-libdwarf-20180527
shrinking /nix/store/sdklf7331qsnjjw3y638jswddnfgnmrx-libdwarf-20180527/lib/libdwarf.so.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdklf7331qsnjjw3y638jswddnfgnmrx-libdwarf-20180527/lib 
patching script interpreter paths in /nix/store/sdklf7331qsnjjw3y638jswddnfgnmrx-libdwarf-20180527
checking for references to /tmp/nix-build-libdwarf-20180527.drv-0 in /nix/store/sdklf7331qsnjjw3y638jswddnfgnmrx-libdwarf-20180527...
/nix/store/sdklf7331qsnjjw3y638jswddnfgnmrx-libdwarf-20180527
```
