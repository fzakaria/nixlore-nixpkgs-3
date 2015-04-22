From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make buildLocalCabal available in haskell-ng
Date: Wed, 22 Apr 2015 15:05:56 +0000
Message-ID: <7512.c95225262@nixpkgs.nixlore.dev>
In-Reply-To: <7512@nixpkgs.nixlore.dev>
References: <7512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7512#issuecomment-95225262
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I use `cabal2nix --shell` and that works really well for development. However, having to modify a generated file to build (and deploy) your project doesn't sound right.

Also I notice that you didn't mention `cabal2nix` without `--shell`, does that mean it's not intended to work with the new Haskell infrastructure?
