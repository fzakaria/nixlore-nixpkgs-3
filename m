From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Fri, 08 Jun 2018 00:59:37 +0000
Message-ID: <41365.c395612435@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-395612435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41365&attempt_id=a3368eae-1a38-4139-9167-cc0b6aa16bd5)

Attempted: at-spi2-core, at-spi2-atk, fribidi

The following builds were skipped because they don't evaluate on x86_64-darwin: clutter-gtk, gnome3.lightsoff

Partial log (click to expand)
```
Installing /private/tmp/nix-build-at-spi2-atk-2.26.2.drv-0/at-spi2-atk-2.26.2/build/atk-bridge-2.0.pc to /nix/store/hrbrxqf00vranv3z3fz9x3zj97whvyjs-at-spi2-atk-2.26.2/lib/pkgconfig
Installing /private/tmp/nix-build-at-spi2-atk-2.26.2.drv-0/at-spi2-atk-2.26.2/at-spi2-atk.desktop to /nix/store/hrbrxqf00vranv3z3fz9x3zj97whvyjs-at-spi2-atk-2.26.2/lib/gnome-settings-daemon-3.0/gtk-modules
glibPreFixupPhase
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrbrxqf00vranv3z3fz9x3zj97whvyjs-at-spi2-atk-2.26.2/lib
patching script interpreter paths in /nix/store/hrbrxqf00vranv3z3fz9x3zj97whvyjs-at-spi2-atk-2.26.2
/nix/store/wn2d5zz7dp6kd8mjg07dywgs59avziag-at-spi2-core-2.28.0
/nix/store/hrbrxqf00vranv3z3fz9x3zj97whvyjs-at-spi2-atk-2.26.2
/nix/store/19m8mzy9vqqmjhg892a6fmlxqf689wz6-fribidi-1.0.4
```
