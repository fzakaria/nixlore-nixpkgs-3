From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Mon, 19 Feb 2018 10:41:22 +0000
Message-ID: <35151.c366651385@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366651385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35151&attempt_id=4d8799fb-34df-4556-ab20-644a6fd28715)

Partial log (click to expand)
```
test [run-pass] run-pass/option-ext.rs ... ok
test [run-pass] run-pass/or-pattern.rs ... ok
building of '/nix/store/lw134l3lsb32i3a2krqjqlg5yhrwmi6k-rustc-1.22.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/rsa0iw5248y9xiqp44vra7vb36zh74js-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3b5ydbhwcr6gklj898xrw1v3xzwic9qy-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6xqc0s5nfjkn75laj5wz6q2cjcm1nw4l-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6fsa61gk1ji9dl1hk8jymdl39d4p0ymz-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/psv987cpmhwhmmx9bnz0r11dq73p19wc-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y5slgs1av0ks39lyljjp2614hgk2y57d-virt-manager-1.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/y5slgs1av0ks39lyljjp2614hgk2y57d-virt-manager-1.5.0.drv' failed
```
