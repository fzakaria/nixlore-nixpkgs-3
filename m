From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error using ghc821 in nix shell
Date: Wed, 26 Jul 2017 23:37:00 +0000
Message-ID: <27652.c318213736@nixpkgs.nixlore.dev>
In-Reply-To: <27652@nixpkgs.nixlore.dev>
References: <27652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27652#issuecomment-318213736
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear I mean try exactly `nix-shell -I "nixpkgs=$pkg" -p haskell.packages.ghc821.ghc --show-trace` for best results. I'm sorry this command is so brittle.
