From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcp: 4.3.4 -> 4.3.6
Date: Mon, 26 Feb 2018 05:03:23 +0000
Message-ID: <33620.c368390974@nixpkgs.nixlore.dev>
In-Reply-To: <33620@nixpkgs.nixlore.dev>
References: <33620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33620#issuecomment-368390974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33620&attempt_id=f5447426-3a72-4ab2-8d85-cf1d3119c1ca)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/rv9dln5y4m1f5lbyicczfpqfdc0awdd6-closure-info.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/525ifak7z74xd6ypgm2v862b9sqsdm41-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bq6pl88b50mlilvnqkrzy5567096ykvd-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/r1i5frwa9xdnfw2zvz5c2ms0w497yfik-run-nixos-vm.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/3cchqzvk8kb6bb39g1mg66270n6phi75-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/6jqjb0glpaby23qhivnxn8kc6m97qqgz-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/7sar37h467js78q14nlhvrgjfh37320c-nixos-vm.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/vxal454gqcybbn8ikd1kqagp5rch627a-nixos-test-driver-ipv6.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/n6j2kipwnhvzsi1sf2gp86wxiv1al076-vm-test-run-ipv6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/n6j2kipwnhvzsi1sf2gp86wxiv1al076-vm-test-run-ipv6.drv’ failed
```
