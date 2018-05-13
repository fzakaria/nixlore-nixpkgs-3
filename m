From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-gtk-config: Set path for GSettings schemas
Date: Sun, 13 May 2018 01:57:15 +0000
Message-ID: <40420.c388595482@nixpkgs.nixlore.dev>
In-Reply-To: <40420@nixpkgs.nixlore.dev>
References: <40420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40420#issuecomment-388595482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40420&attempt_id=699e6926-9a00-4c6a-95cf-6432f728c28d)

Attempted: kde-gtk-config

Partial log (click to expand)
```
shrinking /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4/lib/libexec/gtk3_preview
shrinking /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4/lib/libexec/gtk_preview
shrinking /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4/lib/libexec/reload_gtk_apps
shrinking /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4/lib/qt-5.10/plugins/kcm_kdegtkconfig.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4/lib
patching script interpreter paths in /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4
checking for references to /build in /nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4...
postPatchMkspecs
/nix/store/75cg604748aicgbanfif6ka63zfn8ad7-kde-gtk-config-5.12.4
```
