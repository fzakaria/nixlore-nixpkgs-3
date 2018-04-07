From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sat, 07 Apr 2018 19:28:11 +0000
Message-ID: <38566.c379493355@nixpkgs.nixlore.dev>
In-Reply-To: <38566@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#issuecomment-379493355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38566&attempt_id=86b53042-b2e2-4c00-86aa-325cdc85ef62)

Attempted: python3Packages.jupyterlab

Partial log (click to expand)
```
cannot build derivation '/nix/store/ggvp6ww093vzhianqwklp745903n5pvq-python3.6-nbformat-4.4.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/80c22z9cpzl917ld1g442wk3b7z5yq6m-python3.6-pyOpenSSL-17.5.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/fwzn24m965c9w8xz682hqnlycalvfgvz-python3.6-ipykernel-4.8.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/8lyzbxr3vbhc7ilkxaggj8cj1y2mnb9s-python3.6-urllib3-1.22.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/mg1d3awm5ybk7qmla8i725da3zhkwcj7-python3.6-nbconvert-5.3.1.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/9slg9qzmlc4q7l086c61ahpmiqzs8xzn-python3.6-requests-2.18.4.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/k8w68s7cji4amywz64qigcnmbiwfz5aw-python3.6-notebook-5.4.1.drv': 22 dependencies couldn't be built
cannot build derivation '/nix/store/h4r8i1iwvyhxasx5r2174j98l65c55f9-python3.6-jupyterlab_launcher-0.10.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rn62f6p5zv35qaj1p8yycmbc3bz36y96-python3.6-jupyterlab-0.31.12.drv': 11 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rn62f6p5zv35qaj1p8yycmbc3bz36y96-python3.6-jupyterlab-0.31.12.drv' failed
```
