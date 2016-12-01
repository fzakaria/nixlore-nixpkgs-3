From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update ipfs to latest 0.4.x
Date: Thu, 01 Dec 2016 22:20:57 +0000
Message-ID: <16705.c264313729@nixpkgs.nixlore.dev>
In-Reply-To: <16705@nixpkgs.nixlore.dev>
References: <16705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16705#issuecomment-264313729
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like  https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/ipfs/default.nix is broken on the stable nixos channel:
```
builder for ‘/nix/store/vwpfqrwflh6khw8xl50si1rcfq6a6nbr-go1.7-ipfs-i20160112--7070b4d.drv’ failed with exit code 99
cannot build derivation ‘/nix/store/phb2b3qkrba1g6yzng9bp6n0gfjr9kqw-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2si7m90l0av9k1h81wpw4iawhz4hz5l7-nixos-system-nixos-16.09.1149.e360c72.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2si7m90l0av9k1h81wpw4iawhz4hz5l7-nixos-system-nixos-16.09.1149.e360c72.drv’ failed
```
@zimbatm Is it a known problem ? Shall open a new issue for this ?
