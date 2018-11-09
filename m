From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Fri, 09 Nov 2018 18:48:14 +0000
Message-ID: <50042.c437457346@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437457346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50042&attempt_id=e1db8308-f34f-43cf-9a96-8aff72cfbbc8)

Attempted: tests.networking, tests.nsd

The following builds were skipped because they don't evaluate on aarch64-linux: tests.avahi

Partial log (click to expand)
```
cannot build derivation '/nix/store/ndyr5zk5fcwgmnzb03lgvhyg1c16yx7s-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4a2hrcrb21i01h480r8ahmmsyi0g1av9-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rk8cd77nh5rd57vggn8lq98aj2x61d8v-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v68l88mwrn6yrp85rm1lmjx9kq8pzg39-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hyagsk1yf2f1l002m1qdmxn6k652bgqq-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l7d1rmxgsgs2176q2c1ybq0b4yinlgn4-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/laxgx19063xb41r5l0vdc7jx8ns3ayl8-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zpk4p6r01v5qj2i3spsf3ar2gn34f3p8-nixos-test-driver-nsd.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/j8fvcg4lsn1gn5kl6vsl3q89vjm0gkik-vm-test-run-nsd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j8fvcg4lsn1gn5kl6vsl3q89vjm0gkik-vm-test-run-nsd.drv' failed
```
