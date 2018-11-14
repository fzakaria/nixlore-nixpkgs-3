From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 05:45:26 +0000
Message-ID: <50342.c438545406@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438545406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50342&attempt_id=4d0ef47f-4c2b-46a1-9f04-5daf7aa2236d)

Attempted: nixosTests.opensmtpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/lj3mw0h813c2qi7kswwm9z3isvcdhqgw-closure-info.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bdbqnna8pf6zvpn7dl5b6jz3dm88839a-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j49rlrh6wx06rj06h9q8j9ly7cdksihf-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nf8icilsjfadbnq02x7qj3iz5b66yyp3-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0rxfqy5kvpjafl5ryn53qdjs1p13w2vw-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1sdlvq13780aib6bg66ipb4jlxv6b0qk-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nr6x4wfz32vqwj3l2flw51a5bh5ccnx0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2d5w2kqrnym0gkdmbi44m9s954ch570d-nixos-test-driver-opensmtpd.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/30ydhy2dn50bjfvqgji4plrmbbx12svh-vm-test-run-opensmtpd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/30ydhy2dn50bjfvqgji4plrmbbx12svh-vm-test-run-opensmtpd.drv' failed
```
