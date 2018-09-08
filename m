From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Sat, 08 Sep 2018 23:41:44 +0000
Message-ID: <46376.c419680189@nixpkgs.nixlore.dev>
In-Reply-To: <46376@nixpkgs.nixlore.dev>
References: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376#issuecomment-419680189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46376&attempt_id=3632c66c-d15f-41c1-bd2e-56023eb23adc)

Attempted: zathura

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w54ldwn28a6a54qfm1922a577sjk5a9i-appstream-glib-0.7.10-installedTests
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w54ldwn28a6a54qfm1922a577sjk5a9i-appstream-glib-0.7.10-installedTests
checking for references to /build in /nix/store/w54ldwn28a6a54qfm1922a577sjk5a9i-appstream-glib-0.7.10-installedTests...
cannot build derivation '/nix/store/l9nc2ga6fhkp8sffimbxym8izbps5nyk-zathura-core-0.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mfch267srs3q57in8nqd06fdak0fljdp-zathura-djvu-0.2.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jvvjqyjhzp6rc401dpm4skhmmf9vg65l-zathura-pdf-mupdf-0.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hrw35888ggdn97gaa2kml7cphrzmkcwc-zathura-ps-0.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/niz2cdkw51aadzkz2lkp8w518hw2hxsh-zathura-with-plugins-0.4.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/niz2cdkw51aadzkz2lkp8w518hw2hxsh-zathura-with-plugins-0.4.0.drv' failed
```
