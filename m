From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Fri, 29 Apr 2016 05:59:34 +0000
Message-ID: <15043.c215632980@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-215632980
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs/default.nix composes the whole thing, while pkgs/top-level/default.nix composes just one stage --- it's not just a matter of default arguments.

I see, but that's still not a barrier to merging them. I did so [here](https://github.com/Ericson2314/nixpkgs/compare/cross...Mathnerd314:cross) ([full diff](https://github.com/NixOS/nixpkgs/compare/master...Mathnerd314:cross)), along with my other suggested changes.
