From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25 -> 1.8.25p1 (bugfix for systems w/o ppoll)
Date: Sun, 16 Sep 2018 00:51:00 +0000
Message-ID: <46682.c421663378@nixpkgs.nixlore.dev>
In-Reply-To: <46682@nixpkgs.nixlore.dev>
References: <46682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46682#issuecomment-421663378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46682&attempt_id=9bafbdd5-95fa-4f60-8510-9e32513ef380)

Attempted: tests.sudo

Partial log (click to expand)
```
cannot build derivation '/nix/store/fbjz1qradpbjhiig97dixn07ha8qa41w-system-units.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/dr6k93000dygqjqdwi27rhk97p6c7z23-user-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/87zq6aq5zaibpv8znl537nqariq8r8mi-etc.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0siqzfhpzshi54bbx03g8rgi6syya92b-nixos-system-machine-19.03.git.f3221a8.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/4wakisy0mzlwchqnnlys1wgdyi04fpld-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jb86vslzkw8la17b58034kprs95fiv7y-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g7k58ch66ami8mjxrhvhpk7i7a0d4zh2-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hg80sqqsbhwy9v4amg4kgql74hjddvyk-nixos-test-driver-sudo.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rz4psbn3qgr02rwxj2y39y2j6s22yick-vm-test-run-sudo.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rz4psbn3qgr02rwxj2y39y2j6s22yick-vm-test-run-sudo.drv' failed
```
