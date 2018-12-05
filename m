From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 05 Dec 2018 23:58:53 +0000
Message-ID: <43795.c444697383@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-444697383
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's actually been lots of progress:

* The current official static `stack` release is built using this stuff.
* https://github.com/NixOS/nixpkgs/pull/48803 is an effort to move more of [static-haskell-nix](https://github.com/nh2/static-haskell-nix/) directly into nixpkgs. But it continues to be ready now when you need to build something statically.
* On MuniHac people worked on [`integer-openssl`](https://github.com/ch1bo/integer-openssl), which is a BSD-licensed `integer-gmp` alternative.

That said, merging the Cabal patches would be something extremely beneficial to reduce long-term maintenance overhead.
