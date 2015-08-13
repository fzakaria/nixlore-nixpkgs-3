From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC and Clang include paths missing
Date: Thu, 13 Aug 2015 09:10:01 +0000
Message-ID: <9230.c130586739@nixpkgs.nixlore.dev>
In-Reply-To: <9230@nixpkgs.nixlore.dev>
References: <9230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9230#issuecomment-130586739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nix philosophy &ndash; we are explicit about dependencies and don't want to pick up undeclared ones. Probably see the wiki entry about [developing with nix](https://nixos.org/wiki/Development_Environments).
