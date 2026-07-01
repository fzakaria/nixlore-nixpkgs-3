From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *** abort because of serious configure-time warning from Cabal
Date: Wed, 01 Jul 2026 06:29:37 +0000
Message-ID: <32586.c4850921716@nixpkgs.nixlore.dev>
In-Reply-To: <32586@nixpkgs.nixlore.dev>
References: <32586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32586#issuecomment-4850921716
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I think I ran into this problem when trying to build a package with a certain version of process. What I find confusing is that cabal, using the same ghc, was able to build without any overrides.

How come with the same ghc, nix fails with cabal saying ghc uses a different process version, but running `cabal build` directly works?

Thanks.
