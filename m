From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs package updates
Date: Wed, 18 Jul 2018 12:33:39 +0000
Message-ID: <43609.c405914805@nixpkgs.nixlore.dev>
In-Reply-To: <43609@nixpkgs.nixlore.dev>
References: <43609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43609#issuecomment-405914805
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel with the latest update i get the following error:
```
builder for '/nix/store/ail1ns5x2rbmp7nd2xjpg0b005j8m3rr-emacs-term-plus-20170508.1717.drv' failed with exit code 255; last 8 log lines:
  unpacking sources
  unpacking source archive /nix/store/jnwha91gkpdpf917k8y0im8jc27hsfmk-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  building
  Recipe 'term-plus' contains mismatched package name 'term+'
cannot build derivation '/nix/store/r9w1xk01bp5mz1risxdaq9y8qwpvsblm-emacs-with-packages-26.1.drv': 1 dependencies couldn't be built
```
