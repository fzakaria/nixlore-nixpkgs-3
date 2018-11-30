From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.2
Date: Fri, 30 Nov 2018 12:50:14 +0000
Message-ID: <51252.c443194249@nixpkgs.nixlore.dev>
In-Reply-To: <51252@nixpkgs.nixlore.dev>
References: <51252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51252#issuecomment-443194249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51252&attempt_id=10ef45d7-6e3c-4e88-abf2-c7c7496d3194)

Attempted: nixosTests.firewall

Partial log (click to expand)
```
cannot build derivation '/nix/store/zgb8vbjybmybh1kirl0rgmkbmhqdf85g-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1k2gvqy8pd2z6hkicl26zrfrhvr188vl-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bm72a0lxw4q4g0y5d47gmf37vnkxgnis-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s9f0xcw3ay2wdjrf1ll4hb8r4bpn54n2-run-nixos-vm.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5mjlnbyrzqmj8886af9xyak308ac2y06-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qidxacsb9bfnrascvkj7kihwn58b43hg-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z5vbhpbskaslvssxdvnhni7638kbbc1v-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7xlabicykwrnv1ygrljk5glia3b30s4k-nixos-test-driver-firewall.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ndxmf9gwlj65r11gz764801vrx5xy0v1-vm-test-run-firewall.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ndxmf9gwlj65r11gz764801vrx5xy0v1-vm-test-run-firewall.drv' failed
```
