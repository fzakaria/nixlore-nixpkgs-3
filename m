From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 19:13:45 +0000
Message-ID: <36142.c369698535@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369698535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=82a358eb-7d68-4cbc-8fa5-bf5247d000f7)

Partial log (click to expand)
```
find /nix/store/4h0lxl0gkjpa44k8dg3v1wvxwwc95bp6-deepin-icon-theme-15.12.52/share/icons -type f -exec chmod 644 {} \;
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4h0lxl0gkjpa44k8dg3v1wvxwwc95bp6-deepin-icon-theme-15.12.52
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4h0lxl0gkjpa44k8dg3v1wvxwwc95bp6-deepin-icon-theme-15.12.52
checking for references to /build in /nix/store/4h0lxl0gkjpa44k8dg3v1wvxwwc95bp6-deepin-icon-theme-15.12.52...
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
/nix/store/4h0lxl0gkjpa44k8dg3v1wvxwwc95bp6-deepin-icon-theme-15.12.52
```
