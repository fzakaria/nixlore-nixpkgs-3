From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvs: build with CGAL 4.12
Date: Fri, 29 Jun 2018 02:32:40 +0000
Message-ID: <42590.c401229467@nixpkgs.nixlore.dev>
In-Reply-To: <42590@nixpkgs.nixlore.dev>
References: <42590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42590#issuecomment-401229467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42590&attempt_id=6039729a-60d9-4f07-82da-fbb5d35cd330)

Attempted: openmvs

Partial log (click to expand)
```
shrinking /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/lib/OpenMVS/libMVS.so
shrinking /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/bin/InterfaceVisualSFM
shrinking /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/bin/DensifyPointCloud
shrinking /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/bin/ReconstructMesh
shrinking /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/bin/RefineMesh
shrinking /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/bin/TextureMesh
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/lib  /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26/bin
patching script interpreter paths in /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26
checking for references to /build in /nix/store/4blm4g29rsba79pszix4grkaxcp1p93h-openmvs-unstable-2018-05-26...
```
