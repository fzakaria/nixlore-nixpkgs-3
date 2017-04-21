From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_idris_1.0_won=E2=80=99t_compile_files?=
Date: Fri, 21 Apr 2017 08:29:00 +0000
Message-ID: <25076.c296125884@nixpkgs.nixlore.dev>
In-Reply-To: <25076@nixpkgs.nixlore.dev>
References: <25076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25076#issuecomment-296125884
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -L${gmp}/lib" idris -o test test.idr
/nix/store/nm9r5lymydnsrlxjn30ym2kix6mbyr19-binutils-2.27/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
FAILURE: "gcc" ["-O2","-fwrapv","-fno-strict-overflow","-DHAS_PTHREAD","-DIDRIS_ENABLE_STATS","-I.","/tmp/idris3040891721303455736.c","-L/nix/store/9ylgifsz3r45my3ys3nlx74j2cph3dj7-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/rts/","-lidris_rts","-lgmp","-lpthread","-I/nix/store/9ylgifsz3r45my3ys3nlx74j2cph3dj7-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/rts/","-lm","-I.","-I.","-I/nix/store/9ylgifsz3r45my3ys3nlx74j2cph3dj7-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/libs/prelude","-I/nix/store/9ylgifsz3r45my3ys3nlx74j2cph3dj7-idris-1.0/share/x86_64-linux-ghc-8.0.2/idris-1.0/libs/base","-o","test"]
```
