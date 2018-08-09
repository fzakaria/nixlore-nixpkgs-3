From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: 17.10.6 -> 17.10.8
Date: Thu, 09 Aug 2018 01:45:28 +0000
Message-ID: <44791.c411610409@nixpkgs.nixlore.dev>
In-Reply-To: <44791@nixpkgs.nixlore.dev>
References: <44791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44791#issuecomment-411610409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44791&attempt_id=3d2aa956-b4a4-4525-ba14-0171e2038aff)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8/share/themes
cp -r deepin /nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8/share/themes/
cp -r deepin-dark /nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8
checking for references to /tmp/nix-build-deepin-gtk-theme-17.10.8.drv-0 in /nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8...
/nix/store/9hwrq8x5i0r48mlqpl8zpwd1jl08pzb5-deepin-gtk-theme-17.10.8
```
