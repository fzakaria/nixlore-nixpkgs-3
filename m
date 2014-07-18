From: "soenkehahn" <soenkehahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails for cabal packages with conditionals in test suites
Date: Fri, 18 Jul 2014 06:18:39 +0000
Message-ID: <3283.c49399021@nixpkgs.nixlore.dev>
In-Reply-To: <3283@nixpkgs.nixlore.dev>
References: <3283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3283#issuecomment-49399021
X-GitHub-Login: soenkehahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `buildLocalCabal` (and variants) could use `cabal-install`s new option `--allow-newer` when it's available.
