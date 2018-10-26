From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.7 -> 4.3.9
Date: Fri, 26 Oct 2018 20:20:47 +0000
Message-ID: <49179.c433531832@nixpkgs.nixlore.dev>
In-Reply-To: <49179@nixpkgs.nixlore.dev>
References: <49179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49179#issuecomment-433531832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49179&attempt_id=51197614-b1a3-494f-bb07-44ce3e839fa6)

Attempted: pulseeffects

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.30.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.30.0-src/src/libsyntax_ext)
   Compiling rustc_metadata_utils v0.0.0 (file:///build/rustc-1.30.0-src/src/librustc_metadata_utils)
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/amvxhnkmn7szrbgp5k6zrd9nrms8i7cj-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s45nfy009nwq82bh7k6440z6q1ga7d82-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p0xv7zlsf8qf5k08c0fp65bpfdp7v4s7-gst-plugins-bad-1.14.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vqhk2zgl0hiy6s1k22mnb54xjlzbxf55-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1jismzngfik2j1ln575dr6d2s6lhxbv-pulseeffects-4.3.9.drv': 2 dependencies couldn't be built
error: build of '/nix/store/m1jismzngfik2j1ln575dr6d2s6lhxbv-pulseeffects-4.3.9.drv' failed
```
