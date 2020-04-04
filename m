From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.lua-mode fails to build
Date: Sat, 04 Apr 2020 13:28:24 +0000
Message-ID: <71948.c609028461@nixpkgs.nixlore.dev>
In-Reply-To: <71948@nixpkgs.nixlore.dev>
References: <71948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71948#issuecomment-609028461
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this failing for me again on master.
```
hash mismatch in fixed-output derivation '/nix/store/iss0dg74shwiph6yaagfwl8b36p4yspn-source':
  wanted: sha256-zYblcl7qdJuXdcdsFvH3P3PxTEEsACelR86eesaetjk=
  got:    sha256-xN+1ZAX3w1KfXruZ+qZCoEv1zv5+Vqtl0IdRsYVVlms=
cannot build derivation '/nix/store/7w9p6036byfydaz1b18sm5ih09lhxm8p-emacs-lua-mode-20191204.1434.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xg804d5miz44bwqhi1x5ydlvljx7n8z6-emacs-auctex-lua-20151121.1610.drv': 1 dependencies couldn't be built
```

What's wrong with this package?
