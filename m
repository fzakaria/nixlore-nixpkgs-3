From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-gtk-theme: 17.10.6 -> 17.10.8
Date: Thu, 09 Aug 2018 02:39:15 +0000
Message-ID: <44791.c411618153@nixpkgs.nixlore.dev>
In-Reply-To: <44791@nixpkgs.nixlore.dev>
References: <44791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44791#issuecomment-411618153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44791&attempt_id=b1f72882-49f7-49fe-87e6-7a98044a8840)

Attempted: deepin.deepin-gtk-theme

Partial log (click to expand)
```
install flags: SHELL=/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
mkdir -p /nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8/share/themes
cp -r deepin /nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8/share/themes/
cp -r deepin-dark /nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8/share/themes/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8
checking for references to /build in /nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8...
/nix/store/wcwn311jbsw4sx3ma2c50ijddq4syah5-deepin-gtk-theme-17.10.8
```
