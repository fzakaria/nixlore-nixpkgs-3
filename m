From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Transporter: init at 1.3.3
Date: Mon, 28 May 2018 20:16:05 +0000
Message-ID: <41127.c392597184@nixpkgs.nixlore.dev>
In-Reply-To: <41127@nixpkgs.nixlore.dev>
References: <41127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41127#issuecomment-392597184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41127&attempt_id=d21b5a52-0fb2-4538-9dbd-d68de1351fe8)

Attempted: transporter

Partial log (click to expand)
```
test [run-pass] run-pass/const-enum-cast.rs ... ok
test [run-pass] run-pass/const-cross-crate-extern.rs ... ok
building of '/nix/store/iwv52k8g0r4brn2dpc10zhz7y40q245s-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/m1w2n07q9js00hbxw8r9g96v9r6pfrfs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qml59i5m9rcy4na5fsavvjn6j28dby07-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5756v6wrjaiz304v44xyxfqv1rarqgsd-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ns50h0m1p63fncbmh994vi9lhhyf7nsp-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0kzjrql64d47dz6nh275c8xyhxn44v9s-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/algpb7v9a164spfprmz4b5f560x3w7wc-Transporter-1.3.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/algpb7v9a164spfprmz4b5f560x3w7wc-Transporter-1.3.3.drv' failed
```
