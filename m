From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.functory: 0.5 -> 0.6
Date: Wed, 06 Jun 2018 20:15:33 +0000
Message-ID: <41596.c395199132@nixpkgs.nixlore.dev>
In-Reply-To: <41596@nixpkgs.nixlore.dev>
References: <41596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41596#issuecomment-395199132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41596&attempt_id=57b72eb1-96a0-49ae-9761-50e36c2079b4)

Attempted: ocamlPackages.functory, cubicle

Partial log (click to expand)
```
install flags: SHELL=/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash install
mkdir -p /nix/store/wlzw3cda78palfwpwvgmhqikyknpr4af-cubicle-1.1.1/bin
cp -f cubicle.opt /nix/store/wlzw3cda78palfwpwvgmhqikyknpr4af-cubicle-1.1.1/bin/cubicle
Installation completed in /nix/store/wlzw3cda78palfwpwvgmhqikyknpr4af-cubicle-1.1.1/bin. You may want to copy (doc/)emacs/cubicle-mode.el in your emacs.d if you use Emacs.
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlzw3cda78palfwpwvgmhqikyknpr4af-cubicle-1.1.1/bin
patching script interpreter paths in /nix/store/wlzw3cda78palfwpwvgmhqikyknpr4af-cubicle-1.1.1
/nix/store/ai6hvwc35d9lraqrwkdp9p33z7zm7938-ocaml4.05.0-functory-0.6
/nix/store/wlzw3cda78palfwpwvgmhqikyknpr4af-cubicle-1.1.1
```
