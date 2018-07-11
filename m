From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: get rid of composableDerivation
Date: Wed, 11 Jul 2018 17:03:00 +0000
Message-ID: <43364.c404241874@nixpkgs.nixlore.dev>
In-Reply-To: <43364@nixpkgs.nixlore.dev>
References: <43364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43364#issuecomment-404241874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43364&attempt_id=28757393-5227-486d-b6a0-37449ae64293)

Attempted: fltk

Partial log (click to expand)
```
shrinking /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/lib/libfltk_forms.so.1.3
shrinking /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/lib/libfltk.so.1.3
shrinking /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/bin/fluid
gzipping man pages under /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/lib  /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/bin
patching script interpreter paths in /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4
/nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4/bin/fltk-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4...
/nix/store/wbxcmip0cxz3k5lbq1j7b7ddfni6syp5-fltk-1.3.4
```
