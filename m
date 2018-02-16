From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: 1.10.7 -> 1.10.8
Date: Fri, 16 Feb 2018 04:41:34 +0000
Message-ID: <35007.c366142597@nixpkgs.nixlore.dev>
In-Reply-To: <35007@nixpkgs.nixlore.dev>
References: <35007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35007#issuecomment-366142597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35007&attempt_id=6687747c-3cfa-4d20-adfb-3ab426096432)

Partial log (click to expand)
```
shrinking /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/bin/conky
shrinking /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/lib/conky/libcairo_imlib2_helper.so
shrinking /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/lib/conky/libimlib2.so
shrinking /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/lib/conky/libcairo.so
gzipping man pages under /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/lib  /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8/bin
patching script interpreter paths in /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8
checking for references to /build in /nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8...
/nix/store/gs2hpd2cariq6hxhm2yv071p73w1j1r4-conky-1.10.8
```
