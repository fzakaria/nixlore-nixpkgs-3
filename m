From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 21:57:32 +0000
Message-ID: <37589.c375109451@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375109451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=4accb538-1c61-45bd-924c-b22ae561a841)

Attempted: lilypond, guile_2_2, guile_2_0, guile_1_8

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/0sc10a4p6755ip9mc36n2074w43plj19-cargo-0.24.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bhx9p0if71dbh8v9y5k9db4bs60p4a51-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/86wzg7sq3z1ii0kqrhi2zli5wh010vi5-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/70wnd6afm5pmk6d2k0z3cw2cyd5hv72v-lilypond-2.18.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/70wnd6afm5pmk6d2k0z3cw2cyd5hv72v-lilypond-2.18.2.drv', '/nix/store/bihipxw1l44rwc1ipypb9d4a54ppxp33-guile-1.8.8.drv', '/nix/store/in3ggjvxcbqfms67wg99dp1fm4nf8sx3-guile-2.0.13.drv', '/nix/store/p05xvdj18z5vcl19k2g942pl6yqxi9mn-guile-2.2.3.drv' failed
```
