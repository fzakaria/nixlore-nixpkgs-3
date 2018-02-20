From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 20 -> 20.1
Date: Tue, 20 Feb 2018 20:41:58 +0000
Message-ID: <35239.c367112238@nixpkgs.nixlore.dev>
In-Reply-To: <35239@nixpkgs.nixlore.dev>
References: <35239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35239#issuecomment-367112238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35239&attempt_id=4b0fdf57-7b02-400c-87b0-4976bceda529)

Partial log (click to expand)
```
cannot build derivation '/nix/store/k5h37lgxs3sb88djq96mhafv3vh20hg5-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nkfy38npvjd6jidyxbss1957lsnvfkrw-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fbav5yjwd8mjxizmb7256m76dds8drzz-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/97fsfps5p98hlzzwjkkwdzyly7bp05sp-nixos-system-bob--18.03.git.4886194.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2vdrqlqlw99454d6zqqm21paja8g96y3-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfys0b9xlk13w6b3w06dk1d0wcc0l2hb-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n72vxxr9aavyyskcbpds4iibc5q3ypv3-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r0wl4srmsidiral9vwljwl05lx8h0xs8-nixos-test-driver-cjdns.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pl2mwpwmcil738y32wi3qjycmv0g5553-vm-test-run-cjdns.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pl2mwpwmcil738y32wi3qjycmv0g5553-vm-test-run-cjdns.drv' failed
```
