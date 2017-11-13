From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-tools: 0.70 -> 0.80
Date: Mon, 13 Nov 2017 15:56:17 +0000
Message-ID: <31561.r76149437@nixpkgs.nixlore.dev>
In-Reply-To: <31561@nixpkgs.nixlore.dev>
References: <31561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31561#pullrequestreview-76149437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  /nix/store/8awvd15bpmm00fds1bj5rf79zj95hi87-source.drv
  /nix/store/8dilpqchdq35alcxjn2h8z195da0mqad-pdf-tools.drv
  /nix/store/szx2bxb8z61sykc2iavbm26sv8nzmsd8-let-alist-1.0.5.el.drv
  /nix/store/krgnhb1zld5dbh5jqfn6w9bf50pv88c0-emacs-let-alist-1.0.5.drv
  /nix/store/xpzy70fig5c45mrdvilwr4wx7186rv59-emacs-tablist-0.70.drv
  /nix/store/8rw4vvi6063ny773hiidg7rh9jx57l7m-emacs-pdf-tools-20171012.2226.drv
these paths will be fetched (0.01 MiB download, 0.06 MiB unpacked):
  /nix/store/2vjqbj1x13lbr0plbhav95sll7bpvd01-package-build.el
copying path '/nix/store/2vjqbj1x13lbr0plbhav95sll7bpvd01-package-build.el' from 'https://cache.nixos.org'...
error: a 'x86_64-darwin' is required to build '/nix/store/8dilpqchdq35alcxjn2h8z195da0mqad-pdf-tools.drv', but I am a 'x86_64-linux'
```
