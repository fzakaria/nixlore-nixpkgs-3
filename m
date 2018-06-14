From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Thu, 14 Jun 2018 07:35:15 +0000
Message-ID: <41940.c397200802@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397200802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41940&attempt_id=da968cb0-f772-4296-ae94-4de30a1e4039)

Attempted: emacsPackagesNg.pdf-tools

Partial log (click to expand)
```
/private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/source/lisp/pdf-util.el -> /private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/pdf-toolsHosawF/pdf-tools-0.80-20180429-git/pdf-util.el
/private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/source/lisp/pdf-view.el -> /private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/pdf-toolsHosawF/pdf-tools-0.80-20180429-git/pdf-view.el
/private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/source/lisp/pdf-virtual.el -> /private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/pdf-toolsHosawF/pdf-tools-0.80-20180429-git/pdf-virtual.el
/private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/source/server/epdfinfo -> /private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/pdf-toolsHosawF/pdf-tools-0.80-20180429-git/epdfinfo
Built in 0.036s, finished at Thu Jun 14 08:20:15 2018
glibPreInstallPhase
installing
Opening input file: No such file or directory, /private/tmp/nix-build-emacs-pdf-tools-0.80-20180429-git.drv-0/source/pdf-tools-0.80snapshot20180429snapshot.tar
builder for '/nix/store/s5zrsn5drlr6mdgmikxx0zlaa24hkgmg-emacs-pdf-tools-0.80-20180429-git.drv' failed with exit code 255
error: build of '/nix/store/s5zrsn5drlr6mdgmikxx0zlaa24hkgmg-emacs-pdf-tools-0.80-20180429-git.drv' failed
```
