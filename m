From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-convolver: 3.1.0 -> 4.0.0
Date: Wed, 13 Jun 2018 14:53:26 +0000
Message-ID: <41924.c396966662@nixpkgs.nixlore.dev>
In-Reply-To: <41924@nixpkgs.nixlore.dev>
References: <41924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41924#issuecomment-396966662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41924&attempt_id=03f8007a-073d-4ada-8537-acf1f4a8830d)

Attempted: zita-convolver

Partial log (click to expand)
```
install -m 755 libzita-convolver.so.4.0.0 /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0/lib
ln -sf libzita-convolver.so.4.0.0 /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0/lib/libzita-convolver.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0
shrinking /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0/lib/libzita-convolver.so.4.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0/lib
patching script interpreter paths in /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0
checking for references to /build in /nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0...
/nix/store/k8zxm4njwidx5j68cx8affmm72qhw33a-zita-convolver-4.0.0
```
