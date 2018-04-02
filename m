From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add user channels to the default nix path
Date: Mon, 02 Apr 2018 19:26:30 +0000
Message-ID: <38351.c378018260@nixpkgs.nixlore.dev>
In-Reply-To: <38351@nixpkgs.nixlore.dev>
References: <38351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38351#issuecomment-378018260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38351&attempt_id=910cdc4c-7d78-4147-b488-51a4b458d662)

Attempted: tests.openssh

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/3970kh8h84fcwjmcw0kvw69xj5dx6wfz-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/v03dl9939xcg6sqfin8fb4kb2bsvsyk7-nixos-vm.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/18466xh1i341grvlisxif2959al1cw5i-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/xcyxdcsjb6f54bypiv2i8231bms1c9d0-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mvzidnd909ksxyr5z9jwa85m1ppmacpf-run-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/qaaaivv8z1y7cn6cfrsi84p89dv900rm-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zsdf1xs9933pjj6pwy2bkx0md518dyzp-nixos-test-driver-openssh.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/c5shh79ayzw035ycimm658c50nsciwcm-vm-test-run-openssh.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c5shh79ayzw035ycimm658c50nsciwcm-vm-test-run-openssh.drv’ failed
```
