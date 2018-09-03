From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magit-todos: fix build by providing git as input.
Date: Mon, 03 Sep 2018 21:40:51 +0000
Message-ID: <45999.c418196268@nixpkgs.nixlore.dev>
In-Reply-To: <45999@nixpkgs.nixlore.dev>
References: <45999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45999#issuecomment-418196268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45999&attempt_id=73d50ec0-f835-4048-be0b-59f620eb7003)

Attempted: emacsPackagesNg.magit-todos

Partial log (click to expand)
```
Compiling /nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos-autoloads.el...
Compiling /nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos-pkg.el...
Compiling /nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339/share/emacs/site-lisp/elpa/magit-todos-20180716.2339/magit-todos.el...
Done (Total of 1 file compiled, 2 skipped)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339
checking for references to /build in /nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339...
/nix/store/5qzqmswd9kldjjhcc6faa6i3b6cack2v-emacs-magit-todos-20180716.2339
```
