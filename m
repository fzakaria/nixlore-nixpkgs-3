From: "sboosali" <sboosali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi stopped working recently on nixos-rebuild
Date: Sat, 23 Feb 2019 05:41:25 +0000
Message-ID: <52283.c466619425@nixpkgs.nixlore.dev>
In-Reply-To: <52283@nixpkgs.nixlore.dev>
References: <52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52283#issuecomment-466619425
X-GitHub-Login: sboosali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, I have this error when building `ghc` via `musl` (i.e. `pkgsCross.musl64.haskell.packages.ghc863`).
