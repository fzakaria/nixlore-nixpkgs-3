From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: 17.10.9 -> 17.10.10
Date: Sat, 10 Nov 2018 08:13:16 +0000
Message-ID: <50145.c437567070@nixpkgs.nixlore.dev>
In-Reply-To: <50145@nixpkgs.nixlore.dev>
References: <50145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50145#issuecomment-437567070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50145&attempt_id=e0395a1b-08f8-4cbc-81e1-a80adc6ef458)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10/share/themes
cp -r deepin /nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10/share/themes/
cp -r deepin-dark /nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10
checking for references to /build in /nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10...
/nix/store/zadh640vqailldyfsqprrl3x5vdzhm3a-deepin-gtk-theme-17.10.10
```
