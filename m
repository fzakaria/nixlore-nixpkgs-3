From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request] browsh
Date: Fri, 27 Jul 2018 18:29:51 +0000
Message-ID: <43283.c408502380@nixpkgs.nixlore.dev>
In-Reply-To: <43283@nixpkgs.nixlore.dev>
References: <43283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43283#issuecomment-408502380
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably use `buildGoPackage` to build this as a derivation, you do not need to use the binary release. See the package being built in [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=browsh) as an example of how to build it.

I can probably package it up this weekend if no one has already done that.
