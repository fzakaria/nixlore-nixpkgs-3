From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.9.0 -> 1.10.0
Date: Sat, 04 Aug 2018 22:02:27 +0000
Message-ID: <44472.c410480746@nixpkgs.nixlore.dev>
In-Reply-To: <44472@nixpkgs.nixlore.dev>
References: <44472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44472#issuecomment-410480746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44472&attempt_id=5e617667-2ae8-438f-a0b7-d62376a1e48d)

Attempted: tests.netdata

Partial log (click to expand)
```
building '/nix/store/6zd08p7x39qjhcbpj5wpirgsdvxlf89p-user-units.drv'...
building '/nix/store/p7pd62zm8vn2bk10jcpwk71syilbc6zw-system-units.drv'...
cannot build derivation '/nix/store/74kizcs8b3r5119az6jl1hw4nmj5xw5y-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/khjq173ymbdyffxjvwv92wz4cy4jkxwz-nixos-system-netdata-18.09.git.e9e20f0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nhc85j6pvxkzigihs0gmjy80z1v13rky-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2yl3pfg5y738mm2hqh2gfa7alz7rp446-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/adybg5q4dk6q1gsfhzj2z3i5hd0q4f6a-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lv9xba02iyp5f7yz97hzj6k0nwvjxj3y-nixos-test-driver-netdata.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2h95lafiim8pjjxdnnj1zyhnq66d5bjz-vm-test-run-netdata.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2h95lafiim8pjjxdnnj1zyhnq66d5bjz-vm-test-run-netdata.drv' failed
```
