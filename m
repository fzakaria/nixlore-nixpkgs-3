From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs unstable breaks stackage 7.XX
Date: Thu, 21 Dec 2017 18:57:53 +0000
Message-ID: <32704.c353429541@nixpkgs.nixlore.dev>
In-Reply-To: <32704@nixpkgs.nixlore.dev>
References: <32704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32704#issuecomment-353429541
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I am willing to support the last 3 major GHC releases in `haskell.compiler.ghcXYZ` plus an accompanying package set in `haskell.packages.ghcXYZ` that builds "mostly". Anything beyond that has to be done by someone else, preferably in an overlay. 

In particular, Nixpkgs does not try to support any old LTS package sets. We tried that in the past, and it's too much effort.
