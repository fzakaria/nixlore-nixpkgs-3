From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inaccesible info pages
Date: Fri, 11 Dec 2015 09:45:00 +0000
Message-ID: <11500.c163890654@nixpkgs.nixlore.dev>
In-Reply-To: <11500@nixpkgs.nixlore.dev>
References: <11500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11500#issuecomment-163890654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  wrapCC should reexport all non-default outputs for a given compiler (no idea how one is to implement that)

:+1: It seems relatively easy to me, but I'm very scarce on time ATM.

> NixOS gets environment.doc.man

There are some WIPs on that, e.g. `outputsToLink`; also /cc @lethalman. I think the whole thing about _what outputs to install by default_ needs some more careful thinking to get a good design, including also `nix-env`, etc. Discover-ability also seems worse after splitting.

Improving the structure of `*.info` files seems a well-separated issue.
