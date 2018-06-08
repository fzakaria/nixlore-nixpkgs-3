From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Fri, 08 Jun 2018 02:12:30 +0000
Message-ID: <41365.c395623597@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-395623597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41365&attempt_id=701f65c6-2ae1-4426-8478-00b779a63164)

Attempted: at-spi2-core, at-spi2-atk, clutter-gtk, fribidi, gnome3.lightsoff

Partial log (click to expand)
```
shrinking /nix/store/qxzw98vvqlgd6nk5q5j5yxkvqhz9x5lp-lightsoff-3.28.0/bin/.lightsoff-wrapped
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxzw98vvqlgd6nk5q5j5yxkvqhz9x5lp-lightsoff-3.28.0/bin
patching script interpreter paths in /nix/store/qxzw98vvqlgd6nk5q5j5yxkvqhz9x5lp-lightsoff-3.28.0
checking for references to /build in /nix/store/qxzw98vvqlgd6nk5q5j5yxkvqhz9x5lp-lightsoff-3.28.0...
/nix/store/xq43jmz0qxacc9v1m25j5k96snxhsfp1-at-spi2-core-2.28.0
/nix/store/xm381r7cimvvvdr8yv69zd5dkzgyi2z0-at-spi2-atk-2.26.2
/nix/store/7y4cn4sh7c9g75gi71qlsfd9hdaiwwa0-clutter-gtk-1.8.4
/nix/store/mijw0lrsxavi4gjvjqabfdxdpn1p1251-fribidi-1.0.4
/nix/store/qxzw98vvqlgd6nk5q5j5yxkvqhz9x5lp-lightsoff-3.28.0
```
