From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magit-todos: fix build by providing git as input.
Date: Mon, 03 Sep 2018 21:42:42 +0000
Message-ID: <45999.c418196468@nixpkgs.nixlore.dev>
In-Reply-To: <45999@nixpkgs.nixlore.dev>
References: <45999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45999#issuecomment-418196468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45999&attempt_id=7c0df07a-19c3-4ee3-a4e7-412aabbcec14)

Attempted: emacsPackagesNg.magit-todos

Partial log (click to expand)
```
Wrote /nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos-autoloads.el
Checking /nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339...
Compiling /nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos-autoloads.el...
Compiling /nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos-pkg.el...
Compiling /nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos.el...
Done (Total of 1 file compiled, 2 skipped)
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339
/nix/store/nbxk9wbz9466fqxysld5j429rp4xv0yl-emacs-magit-todos-20180716.2339
```
