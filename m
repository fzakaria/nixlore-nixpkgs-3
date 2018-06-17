From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix dockertools.pullImage on darwin
Date: Sun, 17 Jun 2018 20:34:56 +0000
Message-ID: <41908.c397904674@nixpkgs.nixlore.dev>
In-Reply-To: <41908@nixpkgs.nixlore.dev>
References: <41908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41908#issuecomment-397904674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41908&attempt_id=1ca28710-1d31-407a-b3d8-6d271a3355df)

Attempted: tests.docker-tools

Partial log (click to expand)
```
building '/nix/store/hiadprn77k9lmdafrxysfcwgdr4jdds0-system-units.drv'...
building '/nix/store/zzrgdrlxsk1wdbl0jbycrl5wsy8vypg2-xscreensaver.pam.drv'...
cannot build derivation '/nix/store/fmjm8fysxp8bbjr1fjyd2y21n661gb3c-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/swkd1ca0nbk26l4j78y1ffkq2xc7lgv9-nixos-system-docker-18.09.git.fbff70a.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/d0ayldfrmq6y3gaa4dza0pz18xihgca9-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b449z8mbprbxki1wabim8idd6pf2ywpk-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/c4qhc0sg20a6448sxajjcvbqxnwf28x4-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jr31r9lqilnqzj4lv655gvjca835d45y-nixos-test-driver-docker-tools.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hy5dvr2pn81iaa387ff410jip08kx6c7-vm-test-run-docker-tools.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hy5dvr2pn81iaa387ff410jip08kx6c7-vm-test-run-docker-tools.drv' failed
```
