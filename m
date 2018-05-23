From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Wed, 23 May 2018 16:15:40 +0000
Message-ID: <40816.c391407143@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-391407143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=41213cdf-d0cc-49d2-8b25-d5d011402b08)

Attempted: pythonPackages.btchip

Partial log (click to expand)
```
Installing collected packages: btchip-python
Successfully installed btchip-python-0.1.27
/build/btchip-python-0.1.27
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ah9vd541hwrbbaykz2aks8i60k149wmd-python2.7-btchip-python-0.1.27
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ah9vd541hwrbbaykz2aks8i60k149wmd-python2.7-btchip-python-0.1.27/lib
patching script interpreter paths in /nix/store/ah9vd541hwrbbaykz2aks8i60k149wmd-python2.7-btchip-python-0.1.27
checking for references to /build in /nix/store/ah9vd541hwrbbaykz2aks8i60k149wmd-python2.7-btchip-python-0.1.27...
/nix/store/ah9vd541hwrbbaykz2aks8i60k149wmd-python2.7-btchip-python-0.1.27
```
