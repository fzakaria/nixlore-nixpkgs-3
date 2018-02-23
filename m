From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Fri, 23 Feb 2018 19:31:43 +0000
Message-ID: <33620.c368115373@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368115373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=e702f4c0-c070-4b77-bbae-385a6d51e860)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/x6k0hc9ipx1v6s5nicnlapmdk4q4wwsr-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/362rwb07358bcifdpc8mqzdh30s7vmq8-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/djfdp4bgj8j8nxw2ln1a2im0wskyv6nq-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/mgd3d1q2ayfp2cr5gahnkr1kfch5z6j3-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bbhc6fhqhn29damgc2lfmsg9pi1m875p-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/d2fhxfi5jvfrhrczsnjv6xk078blb1vm-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/x2jbczpys8zwl38yzcb1qxshbd9swnp6-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/dr0f9sqrhriqj48kqh1zgif8m496af01-nixos-test-driver-ipv6.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/f34fx31j9gdbrkcmgs5ic44vj372wvdb-vm-test-run-ipv6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/f34fx31j9gdbrkcmgs5ic44vj372wvdb-vm-test-run-ipv6.drv’ failed
```
