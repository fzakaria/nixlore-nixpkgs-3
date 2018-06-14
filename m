From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: fix build
Date: Thu, 14 Jun 2018 07:35:22 +0000
Message-ID: <41940.c397200835@nixpkgs.nixlore.dev>
In-Reply-To: <41940@nixpkgs.nixlore.dev>
References: <41940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41940#issuecomment-397200835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41940&attempt_id=696af050-8cdf-4493-865f-5e4c73d7eee2)

Attempted: emacsPackagesNg.pdf-tools

Partial log (click to expand)
```
/build/source/lisp/pdf-util.el -> /build/pdf-toolsovg3qp/pdf-tools-0.80-20180429-git/pdf-util.el
/build/source/lisp/pdf-view.el -> /build/pdf-toolsovg3qp/pdf-tools-0.80-20180429-git/pdf-view.el
/build/source/lisp/pdf-virtual.el -> /build/pdf-toolsovg3qp/pdf-tools-0.80-20180429-git/pdf-virtual.el
/build/source/server/epdfinfo -> /build/pdf-toolsovg3qp/pdf-tools-0.80-20180429-git/epdfinfo
Built in 0.086s, finished at Thu Jun 14 07:35:21 2018
glibPreInstallPhase
installing
Opening input file: No such file or directory, /build/source/pdf-tools-0.80snapshot20180429snapshot.tar
builder for '/nix/store/k61dyxija68l06v116yp9imykkqf4w7h-emacs-pdf-tools-0.80-20180429-git.drv' failed with exit code 255
error: build of '/nix/store/k61dyxija68l06v116yp9imykkqf4w7h-emacs-pdf-tools-0.80-20180429-git.drv' failed
```
