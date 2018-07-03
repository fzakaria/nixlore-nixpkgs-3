From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rhdf5: fix installation
Date: Tue, 03 Jul 2018 12:59:23 +0000
Message-ID: <42879.c402148256@nixpkgs.nixlore.dev>
In-Reply-To: <42879@nixpkgs.nixlore.dev>
References: <42879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42879#issuecomment-402148256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42879&attempt_id=58defb20-2fa7-4025-b5ce-3d7a345d7f33)

Attempted: rPackages.rhdf5

Partial log (click to expand)
```
** testing if installed package can be loaded
* DONE (rhdf5)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54dj5pz536lscqcc86ynvwq140dk6vdz-r-rhdf5-2.22.0
shrinking /nix/store/54dj5pz536lscqcc86ynvwq140dk6vdz-r-rhdf5-2.22.0/library/rhdf5/libs/rhdf5.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/54dj5pz536lscqcc86ynvwq140dk6vdz-r-rhdf5-2.22.0
/nix/store/54dj5pz536lscqcc86ynvwq140dk6vdz-r-rhdf5-2.22.0/library/rhdf5/downloadHDF5/downloadHDF5.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/54dj5pz536lscqcc86ynvwq140dk6vdz-r-rhdf5-2.22.0...
/nix/store/54dj5pz536lscqcc86ynvwq140dk6vdz-r-rhdf5-2.22.0
```
