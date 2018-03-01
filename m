From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document the "overrides" attribute
Date: Thu, 01 Mar 2018 13:02:20 +0000
Message-ID: <35426.c369584599@nixpkgs.nixlore.dev>
In-Reply-To: <35426@nixpkgs.nixlore.dev>
References: <35426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35426#issuecomment-369584599
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange that the link doesn't work for you. Here's another that goes directly to the subsection:

https://nixos.org/nixpkgs/manual/#how-to-build-with-profiling-enabled

And here's the quote: "Every Haskell package set takes a function called overrides that you can use to manipulate the package as much as you please. "

In effect, `overrides` is to a haskell package set (i.e. `nixos.haskellPackages` or `nixos.haskell.packages.${compiler}`) as `overlays` is to nixpkgs itself. I think.
