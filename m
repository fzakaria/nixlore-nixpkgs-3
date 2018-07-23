From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-vpnc: 1.2.4 -> 1.2.6
Date: Mon, 23 Jul 2018 22:36:39 +0000
Message-ID: <44032.c407222983@nixpkgs.nixlore.dev>
In-Reply-To: <44032@nixpkgs.nixlore.dev>
References: <44032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44032#issuecomment-407222983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44032&attempt_id=a9419522-31c7-4681-bbbb-63ac585d0b99)

Attempted: networkmanager-vpnc

Partial log (click to expand)
```
   Compiling backtrace v0.3.6
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.27.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.27.0-src/src/libsyntax_ext)
building of '/nix/store/dakhciw1l1sjg3aq3lsbi5zws5nbf6aw-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cgddwbffkzq2vkmrp4ja0r3h6skk9mxi-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d1ixd3wxrjwdyafpw1nwnd5cxp7cg2ka-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wjrc526akcfn9vmxjwk3cdh6k9k94c4d-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f7i3rl1blzg9l9sbkh1fgbl4skw1ywgi-network-manager-applet-1.8.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vjrfwm9m3gmv5n2n2286a68ys7hmbsvm-NetworkManager-vpnc-gnome-1.2.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vjrfwm9m3gmv5n2n2286a68ys7hmbsvm-NetworkManager-vpnc-gnome-1.2.6.drv' failed
```
