From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Tue, 13 Feb 2018 22:02:13 +0000
Message-ID: <33708.c365419987@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-365419987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33708&attempt_id=cae4a2ab-1ef5-41d0-8a56-bd7f128df68a)

Partial log (click to expand)
```
cannot build derivation '/nix/store/ifxv75bg73z8czi3h9bvjqm230hla22d-unit-nginx.service.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/113dyxahq52l7l1693nrs4jimzdwkcks-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/77cf4i1lx4g40vvrqdywnrz3gn2niq7c-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l69l8jaqbjzmi13gk58md60dv0mna4b8-nixos-system-webserver-18.03.git.7f8181d.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rwspyna68883l8qc3qq8lfjb81mw5i4x-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mbzycn5q7ndn0c9dd6an2dayiaqcxvx1-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0dwvvk9bnsbzriakgf4plvgy2zmnzw6z-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k0rh09r0a87mxqlfxpwq9k95hnha0spy-nixos-test-driver-nginx-pagespeed.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/py97mp16a4irji509i37yc5mik52c8zq-vm-test-run-nginx-pagespeed.drv': 1 dependencies couldn't be built
error: build of '/nix/store/py97mp16a4irji509i37yc5mik52c8zq-vm-test-run-nginx-pagespeed.drv' failed
```
