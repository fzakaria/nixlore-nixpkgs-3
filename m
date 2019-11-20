From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brotab: init at 0.0.5
Date: Wed, 20 Nov 2019 10:56:27 +0000
Message-ID: <73777.c555951818@nixpkgs.nixlore.dev>
In-Reply-To: <73777@nixpkgs.nixlore.dev>
References: <73777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73777#issuecomment-555951818
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should ilt be added to nixpkgs?

Well first of all, the fact it's not famous enough so that other repos will include it doesn't mean the package is not useful. The least I _can_ in order to support this software is to distribute it, starting with NixOS.

Besides that, it's not just a script that one can `git clone` and link to his `$PATH` - the package consists of several executables the browser extension needs to be aware of. Hence it's almost impossible for NixOS users to use it without installing it the Nix way.  EDIT: see https://github.com/balta2ar/brotab/issues/7
