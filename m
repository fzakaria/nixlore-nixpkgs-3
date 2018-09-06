From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: 26 -> 28
Date: Thu, 06 Sep 2018 23:09:17 +0000
Message-ID: <46225.c419270269@nixpkgs.nixlore.dev>
In-Reply-To: <46225@nixpkgs.nixlore.dev>
References: <46225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46225#issuecomment-419270269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46225&attempt_id=075c4bae-e989-428c-96d6-80e6e2b6ca0e)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/lib/ngspice/xtradev.cm
shrinking /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/lib/ngspice/xtraevt.cm
shrinking /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/lib/ngspice/table.cm
shrinking /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/lib/ngspice/digital.cm
shrinking /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/lib/libngspice.so.0.0.0
gzipping man pages under /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/lib  /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28/bin
patching script interpreter paths in /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28
checking for references to /build in /nix/store/6f8hkk296avgsc8dvlp6y6xh98qq7b2g-libngspice-28...
```
