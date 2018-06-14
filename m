From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Thu, 14 Jun 2018 07:34:47 +0000
Message-ID: <41940.c397200693@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397200693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41940&attempt_id=025a1368-d73b-4246-a7b2-7e3fd3d64a30)

Attempted: emacsPackagesNg.pdf-tools

Partial log (click to expand)
```
/build/source/lisp/pdf-util.el -> /build/pdf-toolsAE1I2z/pdf-tools-0.80-20180429-git/pdf-util.el
/build/source/lisp/pdf-view.el -> /build/pdf-toolsAE1I2z/pdf-tools-0.80-20180429-git/pdf-view.el
/build/source/lisp/pdf-virtual.el -> /build/pdf-toolsAE1I2z/pdf-tools-0.80-20180429-git/pdf-virtual.el
/build/source/server/epdfinfo -> /build/pdf-toolsAE1I2z/pdf-tools-0.80-20180429-git/epdfinfo
Built in 0.021s, finished at Thu Jun 14 07:34:47 2018
glibPreInstallPhase
installing
Opening input file: No such file or directory, /build/source/pdf-tools-0.80snapshot20180429snapshot.tar
builder for '/nix/store/2swb193iz6ad3i6a1l18m2h5iamfj46d-emacs-pdf-tools-0.80-20180429-git.drv' failed with exit code 255
error: build of '/nix/store/2swb193iz6ad3i6a1l18m2h5iamfj46d-emacs-pdf-tools-0.80-20180429-git.drv' failed
```
