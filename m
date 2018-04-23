From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: cleanup expression
Date: Mon, 23 Apr 2018 00:12:47 +0000
Message-ID: <39351.c383423345@nixpkgs.nixlore.dev>
In-Reply-To: <39351@nixpkgs.nixlore.dev>
References: <39351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39351#issuecomment-383423345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39351&attempt_id=9cabeca4-7d5c-4727-9d3b-6d70e576c124)

Attempted: calc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6
shrinking /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6/lib/libcustcalc.so.2.12.6.6
shrinking /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6/lib/libcalc.so.2.12.6.6
shrinking /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6/bin/calc
gzipping man pages under /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6/lib  /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6/bin
patching script interpreter paths in /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6
checking for references to /build in /nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6...
/nix/store/bzxg2ppbbxnw3y0v0h236ff0q1ida8zi-calc-2.12.6.6
```
