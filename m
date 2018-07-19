From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build statically linked Haskell binaries?
Date: Thu, 19 Jul 2018 00:51:18 +0000
Message-ID: <6855.c406118871@nixpkgs.nixlore.dev>
In-Reply-To: <6855@nixpkgs.nixlore.dev>
References: <6855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6855#issuecomment-406118871
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I PR's a flag to Cabal to make building static binaries easier: https://github.com/haskell/cabal/pull/5446

To answer the original question

>  How to build statically linked Haskell binaries?

https://github.com/nh2/static-haskell-nix shows how you can do that with the `musl` support that has landed in nixpkgs master in the last days.

It can build many Haskell exes already, and I wouldn't be surprised if with nixpkgs 18.09 all of it is easily available.

(Most of the background work has been done by others such as @dtzWill and @Ericson2314)
