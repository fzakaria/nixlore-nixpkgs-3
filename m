From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 21:22:51 +0000
Message-ID: <41175.c392605342@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392605342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=b3a70055-b1bc-48ee-961b-21b2424a4705)

Attempted: wireshark-qt, wireshark-gtk

Partial log (click to expand)
```
   Compiling html5ever v0.20.0
   Compiling cssparser-macros v0.3.0
   Compiling kuchiki v0.6.0
   Compiling html-diff v0.0.6
building of '/nix/store/iwv52k8g0r4brn2dpc10zhz7y40q245s-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/m1w2n07q9js00hbxw8r9g96v9r6pfrfs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qml59i5m9rcy4na5fsavvjn6j28dby07-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5756v6wrjaiz304v44xyxfqv1rarqgsd-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5ymmqi5na1zd0lnpi0yvl5xns6j66p6c-wireshark-gtk-2.4.7.drv': 2 dependencies couldn't be built
error: build of '/nix/store/5ymmqi5na1zd0lnpi0yvl5xns6j66p6c-wireshark-gtk-2.4.7.drv' failed
```
