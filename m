From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: 2.4.4 -> 2.4.5
Date: Sun, 18 Mar 2018 02:51:11 +0000
Message-ID: <37286.c373968895@nixpkgs.nixlore.dev>
In-Reply-To: <37286@nixpkgs.nixlore.dev>
References: <37286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37286#issuecomment-373968895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37286&attempt_id=d8663ee2-5603-4c60-b709-9fb4dbb7b3d5)

Attempted: exempi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5
shrinking /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5/bin/exempi
shrinking /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5/lib/libexempi.so.3.4.5
gzipping man pages under /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5/lib  /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5/bin
patching script interpreter paths in /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5
checking for references to /build in /nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5...
/nix/store/l4nmjlanshgdwrh95g1h0714zcm1kk3z-exempi-2.4.5
```
