From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 23:11:16 +0000
Message-ID: <46362.c420456694@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420456694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=13d4a10d-d321-4146-80e1-d297e859b8fb)

Attempted: alacritty

Partial log (click to expand)
```
cannot build derivation '/nix/store/0fg2mszl1rmld1avjpxndwkqw0jpff11-rust_ignore-0.2.2.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/f8yqibkm8i9sy0qfkddg1ixxylws6c1p-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jc0gc3frjqfxq61syvqk1lvpb6s1frd8-mesa-noglu-18.1.8.drv': 32 dependencies couldn't be built
cannot build derivation '/nix/store/yjxpivc3qr37ba1ysmb6z0c4rjrj2phv-rust_cargo-0.22.0.drv': 86 dependencies couldn't be built
cannot build derivation '/nix/store/p25bnbmhmscxnwhh7r7qrl60jkyx9nwy-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/whdi2yfjx5hkhs8i0c911b6x5lcch64d-libGL-1.0.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/213n3kij0pm6qam2n7j11m446pzyi2hw-rust_cargo-vendor-0.1.13.drv': 85 dependencies couldn't be built
cannot build derivation '/nix/store/g4fwpg2qyyk2xxfpxcdpnjxjrhccbm0j-alacritty-unstable-2018-08-05-vendor.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/cxbxcizjra3vb1pd53az4l6vlq7xpb6z-alacritty-unstable-2018-08-05.drv': 29 dependencies couldn't be built
error: build of '/nix/store/cxbxcizjra3vb1pd53az4l6vlq7xpb6z-alacritty-unstable-2018-08-05.drv' failed
```
