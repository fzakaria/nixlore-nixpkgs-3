From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 6.1.0 -> 6.2.0
Date: Wed, 03 Jan 2018 18:48:22 +0000
Message-ID: <33379.r86457291@nixpkgs.nixlore.dev>
In-Reply-To: <33379@nixpkgs.nixlore.dev>
References: <33379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33379#pullrequestreview-86457291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
   Compiling flate2 v0.2.19
   Compiling rustc_data_structures v0.0.0 (file:///private/tmp/nix-build-rustc-1.21.0.drv-0/rustc-1.21.0-src/src/librustc_data_structures)
   Compiling rls-span v0.4.0
   Compiling rls-data v0.10.0
   Compiling syntax_pos v0.0.0 (file:///private/tmp/nix-build-rustc-1.21.0.drv-0/rustc-1.21.0-src/src/libsyntax_pos)
building of ‘/nix/store/93ii5slzjpniivwd4qamn6mxx7zyfm8p-rustc-1.21.0.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/s0cpvj79mhjc4n03cqdnwdhwzr9cxf49-cargo-0.22.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0241n4dy4zf75fccd4qp40nc99py41ac-fd-6.2.0-vendor.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5bvj9zwy0xbdqbm9xs2q5r66mpgjvbf9-fd-6.2.0.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/5bvj9zwy0xbdqbm9xs2q5r66mpgjvbf9-fd-6.2.0.drv’ failed
```
