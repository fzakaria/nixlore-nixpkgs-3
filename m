From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lambdabot build broken due to failing patch on misfortune
Date: Fri, 05 Jun 2015 17:47:43 +0000
Message-ID: <8195.c109377384@nixpkgs.nixlore.dev>
In-Reply-To: <8195@nixpkgs.nixlore.dev>
References: <8195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8195#issuecomment-109377384
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempts to build `lambdabot` in the current `master` branch look like this:

```
$ nix-build ~/src/nixpkgs -A haskellPackages.lambdabot
error: Package ‘haskell-mueval-0.9.1.1’ in ‘pkgs/development/haskell-modules/hackage-packages.nix:89867’ is marked as broken, refusing to evaluate.
```
