From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.42 -> 2.44
Date: Fri, 20 Apr 2018 20:36:43 +0000
Message-ID: <39280.c383215263@nixpkgs.nixlore.dev>
In-Reply-To: <39280@nixpkgs.nixlore.dev>
References: <39280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39280#issuecomment-383215263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39280&attempt_id=0d156798-c4cf-4ba7-b5f7-475d53acfa7e)

Attempted: asymptote

Partial log (click to expand)
```
   Compiling rustc_data_structures v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_data_structures)
   Compiling rls-data v0.15.0
   Compiling syntax_pos v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_errors)
building of '/nix/store/ay0ygjgzr3xashpglbsy51vw31n5r2dj-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/wafsyk6mrc2xd0af4whc9wfv7rgwpakk-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0sji65xaf5rh18nx183lp28sw8r9yv4j-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1i1wxsqabhf1q4h1z23zqngqy0wbhzsl-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n9i54cf3bi6y5lyzvbz1hgrqxclnw6km-asymptote-2.44.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n9i54cf3bi6y5lyzvbz1hgrqxclnw6km-asymptote-2.44.drv' failed
```
