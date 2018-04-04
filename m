From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: Update SHA and add rev to prevent breakage
Date: Wed, 04 Apr 2018 14:56:27 +0000
Message-ID: <38436.c378630115@nixpkgs.nixlore.dev>
In-Reply-To: <38436@nixpkgs.nixlore.dev>
References: <38436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38436#issuecomment-378630115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38436&attempt_id=f9fe9a99-d678-4394-a6dc-5eaa536621a2)

Attempted: firmwareLinuxNonfree, microcodeAmd

Partial log (click to expand)
```
building
installing
48 blocks
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0y3x2r81gw0293qvkjdd0kzarsls4d3a-amd-ucode-2018-03-20
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/0y3x2r81gw0293qvkjdd0kzarsls4d3a-amd-ucode-2018-03-20
checking for references to /build in /nix/store/0y3x2r81gw0293qvkjdd0kzarsls4d3a-amd-ucode-2018-03-20...
/nix/store/kp33vsmh3bx7dy8xzz76zzpfjasflzqx-firmware-linux-nonfree-2018-03-20
/nix/store/0y3x2r81gw0293qvkjdd0kzarsls4d3a-amd-ucode-2018-03-20
```
