From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 24 Feb 2018 05:17:00 +0000
Message-ID: <33459.c368201224@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-368201224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33459&attempt_id=61e9c8dc-bac8-44ee-af7e-ef59a202c9a9)

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-glib-networking-2.54.1.drv-0/glib-networking-2.54.1'
make[2]: Leaving directory '/private/tmp/nix-build-glib-networking-2.54.1.drv-0/glib-networking-2.54.1'
make[1]: Leaving directory '/private/tmp/nix-build-glib-networking-2.54.1.drv-0/glib-networking-2.54.1'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bspvgi1av88vclq6sdjb44s08jrks20-glib-networking-2.54.1/lib  /nix/store/1bspvgi1av88vclq6sdjb44s08jrks20-glib-networking-2.54.1/libexec
patching script interpreter paths in /nix/store/1bspvgi1av88vclq6sdjb44s08jrks20-glib-networking-2.54.1
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
/nix/store/1bspvgi1av88vclq6sdjb44s08jrks20-glib-networking-2.54.1
```
