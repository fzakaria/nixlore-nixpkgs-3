From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages: Should `env` provide `cabal-install`?
Date: Wed, 14 Jan 2015 10:39:57 +0000
Message-ID: <5764.c69898087@nixpkgs.nixlore.dev>
In-Reply-To: <5764@nixpkgs.nixlore.dev>
References: <5764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5764#issuecomment-69898087
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, those problems are solved. The `nix-shell` environment does essentially nothing except prepending the new `ghc` binary to your `$PATH` so that it's found before the one you normally use.
