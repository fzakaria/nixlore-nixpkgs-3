From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Fri, 29 Apr 2016 06:17:58 +0000
Message-ID: <15043.c215635850@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-215635850
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like it! Part of me is still partial to a `default.nix` `phase.nix` separation, but it hardly matters. Note that @nbp purposely kept the throw-away-everything semantics for `pkgsWithOverrides` rather than using `__unfix__` for backwards compat, but I'm not at all sure that's preserving a feature rather than a bug. Thanks for taking a good look at this!
