From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: 17.10.9 -> 17.10.10
Date: Sat, 10 Nov 2018 08:13:28 +0000
Message-ID: <50145.c437567077@nixpkgs.nixlore.dev>
In-Reply-To: <50145@nixpkgs.nixlore.dev>
References: <50145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50145#issuecomment-437567077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50145&attempt_id=df31f22b-f266-4aee-bb79-86bd6599b5b6)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10/share/themes
cp -r deepin /nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10/share/themes/
cp -r deepin-dark /nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10
checking for references to /build in /nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10...
/nix/store/4arsjnj2zd6fp8djqi6d4r7bkz34krp2-deepin-gtk-theme-17.10.10
```
