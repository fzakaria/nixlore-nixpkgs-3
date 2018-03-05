From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos home-assistant: a couple of fixes
Date: Mon, 05 Mar 2018 17:47:29 +0000
Message-ID: <36338.c370503128@nixpkgs.nixlore.dev>
In-Reply-To: <36338@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338#issuecomment-370503128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36338&attempt_id=0274b709-d665-499d-ba78-1e2681a4007e)

Partial log (click to expand)
```
cannot build derivation '/nix/store/az1ss83szq492hym0dkq2hd4fv0lx1lv-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pq9cz2p1sn4skg1d89vj1awh69613fzs-system-units.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/h3li50g2q81h5h4fhgi1cfb07x8w7mym-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yxmn6yk5yvcxnblsp1445j48f31xf4g0-nixos-system-hass-18.03.git.9b261bb.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bjifxkw9jsvzsqkmgi6vj7h0dpqd1v19-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1l8hd6s30pja7yrc8akbrk1g5r3wbl83-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x9kgf39wnrcs5b7knbhy8s1k0qvgs1q0-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ar2gnzqh8mz0gkyp9hjix1jmgnxd8yc7-nixos-test-driver-home-assistant.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1llryqh1xmdndgf242y75sn37zbqny48-vm-test-run-home-assistant.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1llryqh1xmdndgf242y75sn37zbqny48-vm-test-run-home-assistant.drv' failed
```
