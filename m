From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easysnap: 2018-10-28 -> 2018-11-20
Date: Wed, 21 Nov 2018 09:27:06 +0000
Message-ID: <50830.c440594774@nixpkgs.nixlore.dev>
In-Reply-To: <50830@nixpkgs.nixlore.dev>
References: <50830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50830#issuecomment-440594774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50830&attempt_id=a0180e33-82bd-458e-ad6c-3d1d866ce4e8)

Attempted: easysnap

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20/bin
patching script interpreter paths in /nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20
/nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20/bin/easysnap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
/nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20/bin/easysnapRecv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20...
/nix/store/czzc1r4ww7ryh48kifql38v549f5zfbs-easysnap-unstable-2018-11-20
```
