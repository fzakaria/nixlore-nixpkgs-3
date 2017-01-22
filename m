From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 17:43:05 +0000
Message-ID: <21822.c274345923@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-274345923
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is outside the scope of this PR, but any conclusion/standardization made here should apply to these packages as well:
```
# HEAD/head files
./pkgs/applications/editors/emacs-modes/proofgeneral/HEAD.nix
./pkgs/development/coq-modules/fiat/HEAD.nix
./pkgs/development/libraries/xcb-util-cursor/HEAD.nix
./pkgs/development/compilers/ghc/head.nix
./pkgs/development/compilers/ghcjs/head.nix
# unstable files
./pkgs/applications/window-managers/bspwm/unstable.nix
./pkgs/applications/window-managers/sxhkd/unstable.nix
./pkgs/applications/networking/remote/freerdp/unstable.nix
./pkgs/applications/science/math/pari/unstable.nix
./pkgs/tools/compression/xdelta/unstable.nix
./pkgs/tools/compression/brotli/unstable.nix
./pkgs/tools/networking/isync/unstable.nix
./pkgs/tools/package-management/nixops/unstable.nix
./pkgs/development/libraries/botan/unstable.nix
./pkgs/development/libraries/audio/lv2/unstable.nix
./pkgs/development/tools/misc/patchelf/unstable.nix
./pkgs/misc/jackaudio/unstable.nix
./pkgs/misc/gnuk/unstable.nix
# grep -l 'git-20' (packages with version prefixed with `git-`)
pkgs/data/fonts/inconsolata/lgc.nix
pkgs/data/fonts/noto-fonts/default.nix
pkgs/shells/pash/default.nix
pkgs/shells/fish-foreign-env/default.nix
pkgs/shells/es/default.nix
pkgs/top-level/python-packages.nix
pkgs/applications/window-managers/velox/default.nix
pkgs/applications/window-managers/compton/git.nix
pkgs/applications/window-managers/stumpwm/default.nix
pkgs/applications/window-managers/orbment/default.nix
pkgs/applications/virtualization/driver/win-pvdrivers/default.nix
pkgs/applications/editors/supertux-editor/default.nix
pkgs/applications/networking/mumble/default.nix
pkgs/applications/networking/remote/remmina/default.nix
pkgs/applications/networking/znc/modules.nix
pkgs/applications/graphics/rawtherapee/dev.nix
pkgs/applications/science/electronics/caneda/default.nix
pkgs/applications/science/math/caffe/default.nix
pkgs/applications/audio/lv2bm/default.nix
pkgs/applications/audio/squeezelite/default.nix
pkgs/applications/audio/foo-yc20/default.nix
pkgs/applications/audio/mod-distortion/default.nix
pkgs/applications/misc/dmenu/wayland.nix
pkgs/applications/misc/st/wayland.nix
pkgs/applications/misc/finalterm/default.nix
pkgs/applications/misc/open-pdf-presenter/default.nix
pkgs/applications/misc/twmn/default.nix
pkgs/applications/misc/llpp/default.nix
pkgs/applications/misc/dfilemanager/default.nix
pkgs/servers/neard/default.nix
pkgs/os-specific/linux/miraclecast/default.nix
pkgs/os-specific/linux/pflask/default.nix
pkgs/tools/security/nsjail/default.nix
pkgs/tools/security/tpm-luks/default.nix
pkgs/tools/networking/email/default.nix
pkgs/tools/networking/horst/default.nix
pkgs/tools/networking/isync/unstable.nix
pkgs/tools/system/das_watchdog/default.nix
pkgs/tools/filesystems/fuse-7z-ng/default.nix
pkgs/tools/misc/mdbtools/git.nix
pkgs/tools/cd-dvd/vobsub2srt/default.nix
pkgs/tools/X11/xprintidle-ng/default.nix
pkgs/tools/X11/dragon-drop/default.nix
pkgs/tools/X11/ksuperkey/default.nix
pkgs/tools/X11/xsettingsd/default.nix
pkgs/tools/X11/skippy-xd/default.nix
pkgs/development/lisp-modules/lisp-packages.nix
pkgs/development/libraries/neardal/default.nix
pkgs/development/libraries/science/math/clblas/cuda/default.nix
pkgs/development/libraries/swc/default.nix
pkgs/development/libraries/wld/default.nix
pkgs/development/compilers/wla-dx/default.nix
pkgs/development/python-modules/pycuda/compyte.nix
pkgs/development/tools/haskell/multi-ghc-travis/default.nix
pkgs/misc/screensavers/xss-lock/default.nix
pkgs/games/rigsofrods/default.nix
# grep -l hg-20
pkgs/applications/window-managers/wmii-hg/default.nix
pkgs/applications/editors/vim/configurable.nix
pkgs/development/libraries/libixp-hg/default.nix
pkgs/development/libraries/ogre/default.nix
```
)
