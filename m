From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Wed, 21 Mar 2018 00:39:01 +0000
Message-ID: <35513.c374804199@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-374804199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=d5f77c80-0f84-4b18-8622-4768e0311c15)

Attempted: deja-dup, epiphany, gnome3.gnome-shell, meson, systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2/lib  /nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2/libexec  /nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2/bin
patching script interpreter paths in /nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2
checking for references to /tmp/nix-build-gnome-shell-3.26.2.drv-0 in /nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2...
/nix/store/a22i3zknpdfyqlsdxxp5b2xwwnlxlijc-deja-dup-36.3
/nix/store/1dyr8vwcj9i0pglkq676zjcw7x4idmdq-epiphany-3.26.6
/nix/store/2i8mkgh2k7r9y6mmbmd627wzfiwf1a42-gnome-shell-3.26.2
/nix/store/w8gg5d2z1hx33017mdg1b68x0fi6pym1-meson-0.44.0
/nix/store/ha5qbmlhqwaq17q7w8fsqnark09gjf14-systemd-237
```
