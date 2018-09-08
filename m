From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sat, 08 Sep 2018 21:44:08 +0000
Message-ID: <45925.c419674839@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-419674839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=84265cbb-507b-424c-ad19-33a9716634e6)

Attempted: python36Packages.pyslurm

Partial log (click to expand)
```
Successfully installed pyslurm-18.8.0.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l0ifdjd7xrn0h5vqy5njpyhdy79i0awh-python3.6-pyslurm-20180908
shrinking /nix/store/l0ifdjd7xrn0h5vqy5njpyhdy79i0awh-python3.6-pyslurm-20180908/lib/python3.6/site-packages/pyslurm/pyslurm.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l0ifdjd7xrn0h5vqy5njpyhdy79i0awh-python3.6-pyslurm-20180908/lib
patching script interpreter paths in /nix/store/l0ifdjd7xrn0h5vqy5njpyhdy79i0awh-python3.6-pyslurm-20180908
checking for references to /build in /nix/store/l0ifdjd7xrn0h5vqy5njpyhdy79i0awh-python3.6-pyslurm-20180908...
/nix/store/l0ifdjd7xrn0h5vqy5njpyhdy79i0awh-python3.6-pyslurm-20180908
```
