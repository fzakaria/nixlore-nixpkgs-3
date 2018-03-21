From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_strongswan: 1.4.1 -> 1.4.3
Date: Wed, 21 Mar 2018 04:09:02 +0000
Message-ID: <37521.c374829535@nixpkgs.nixlore.dev>
In-Reply-To: <37521@nixpkgs.nixlore.dev>
References: <37521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37521#issuecomment-374829535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37521&attempt_id=a166903a-d9b6-4c5f-ad2c-c89e76c22041)

Attempted: networkmanager_strongswan

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nzp80c4608xk4arkabw5ypmy04a2icrw-gnome-keyring-3.20.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4q4ni41al8fhvvymw4wp865nyg2sbl4i-network-manager-applet-1.8.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1f236r1sf5kkwgg7jinbc4vyz3fr2p4l-NetworkManager-strongswan-1.4.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1f236r1sf5kkwgg7jinbc4vyz3fr2p4l-NetworkManager-strongswan-1.4.3.drv' failed
```
