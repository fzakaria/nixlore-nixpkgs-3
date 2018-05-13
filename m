From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-gtk-config: Set path for GSettings schemas
Date: Sun, 13 May 2018 16:10:56 +0000
Message-ID: <40447.c388637879@nixpkgs.nixlore.dev>
In-Reply-To: <40447@nixpkgs.nixlore.dev>
References: <40447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40447#issuecomment-388637879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40447&attempt_id=84def183-bf89-40da-8e41-aae498c06083)

Attempted: kde-gtk-config

Partial log (click to expand)
```
shrinking /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2/lib/libexec/gtk3_preview
shrinking /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2/lib/libexec/gtk_preview
shrinking /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2/lib/libexec/reload_gtk_apps
shrinking /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2/lib/qt-5.10/plugins/kcm_kdegtkconfig.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
/nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2
stripping (with command strip and flags -S) in /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2/lib
patching script interpreter paths in /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2
checking for references to /build in /nix/store/r8xwbrqp86zd2lrnvcxsg45b34vg8lnf-kde-gtk-config-5.12.2...
postPatchMkspecs
```
