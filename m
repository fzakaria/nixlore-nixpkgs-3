From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [HaskellNG] Go back to forcing locale
Date: Thu, 22 Jan 2015 21:44:40 +0000
Message-ID: <5904.c71105143@nixpkgs.nixlore.dev>
In-Reply-To: <5904@nixpkgs.nixlore.dev>
References: <5904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5904#issuecomment-71105143
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? What makes you think that Haskell builds don't run in an UTF-8 environment?
```
$ nix-shell '<nixpkgs>' -A haskell-ng.packages.ghc784.mtl --command 'declare -p LANG'
declare -x LANG="en_US.UTF-8"
```
