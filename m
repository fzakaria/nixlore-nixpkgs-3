From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 15:25:09 +0000
Message-ID: <42065.c397656719@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397656719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=faf14a98-fb1a-475d-85fb-fff5c850c00e)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
checking for log10l declaration... yes
checking for log10l... yes
checking for modfl declaration... yes
building of '/nix/store/hn4paqrba4nmdxs215wwilr90828fihh-gfortran-7.3.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/vxqvnfah56hdlapa3d6yq7g4krnrxivw-gfortran-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3h10vn97c5088fcd0a98f1gpbg657ib0-openblas-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2mlrdd2wkyjibkvn65wdabv0l8fs1f6-python3.6-numpy-1.14.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mnj6zb5zyk85gh2f9a5lp6yym3a12l8s-boost-1.67_0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7cyfzmid5w0mwhp8v1vf1cwdvk153w49-pythonix-0.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7cyfzmid5w0mwhp8v1vf1cwdvk153w49-pythonix-0.1.2.drv' failed
```
