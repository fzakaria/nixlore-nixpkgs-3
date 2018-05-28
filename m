From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Transporter: init at 1.3.3
Date: Mon, 28 May 2018 22:50:00 +0000
Message-ID: <41127.c392613503@nixpkgs.nixlore.dev>
In-Reply-To: <41127@nixpkgs.nixlore.dev>
References: <41127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41127#issuecomment-392613503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41127&attempt_id=554ba7bf-ca4a-4ffa-95ec-303082e0e013)

Attempted: transporter

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/04rc3rxknhf3gpxs0f4l37b6l7hh9kxi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jpc25qranb2dz8vxwf1n6dg594ssi8yc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/73906rjsar0659qnmyapfxxzw47fq5bg-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kbg5w8hk1mfjkjlih7is2wqyifx1bnfs-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8jd729991i04p6dwf5r7nhkz5ry3kmdj-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bvfm3b894ajkbd2accgk694mic1xf191-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gkd5ccfwm140agwh2sxqbf332gfngya1-Transporter-1.3.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gkd5ccfwm140agwh2sxqbf332gfngya1-Transporter-1.3.3.drv' failed
```
