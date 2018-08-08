From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 21:36:13 +0000
Message-ID: <44657.c411560393@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411560393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=cb0a9a97-d2e8-4e84-967d-003a567115a0)

Attempted: python2.pkgs.distributed, python3.pkgs.distributed

Partial log (click to expand)
```
                                        ^~
building of '/nix/store/0bsfv0mr6vf1xvi11nm6fd52adjhz3aq-python2.7-pandas-0.23.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/d6yshyck6a178j2sfdswq3zy8xr86b1p-python2.7-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mx6yr91v3v9kvs60h7sb4izj01a5qjzg-python2.7-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9mzxjjdyzwsxxq3sdh47vc111b2n889d-python2.7-distributed-1.22.1.drv': 4 dependencies couldn't be built
building of '/nix/store/qvrv5d2dw6zxdmqxc311fq0f4ixwvdpm-python3.6-pandas-0.23.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/22hdlj49g7a3zjsnh2n8sfz85wqsrbng-python3.6-partd-0.3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c3mvsf26s2sb639p3mvxdrjx5c2ycjsc-python3.6-dask-0.18.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cdg226yxavzz9zyp9j7d5533p41rby9s-python3.6-distributed-1.22.1.drv': 4 dependencies couldn't be built
error: build of '/nix/store/9mzxjjdyzwsxxq3sdh47vc111b2n889d-python2.7-distributed-1.22.1.drv', '/nix/store/cdg226yxavzz9zyp9j7d5533p41rby9s-python3.6-distributed-1.22.1.drv' failed
```
