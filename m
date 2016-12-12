From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: export `haskellBuildInputs`
Date: Mon, 12 Dec 2016 13:56:05 +0000
Message-ID: <21097.c266436600@nixpkgs.nixlore.dev>
In-Reply-To: <21097@nixpkgs.nixlore.dev>
References: <21097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21097#issuecomment-266436600
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels very ad-hoc'ish. Why do we expose `haskellBuildInputs` but not everything else? Also, all this information is readily available from the `haskellPackages` package set if one just passes an appropriate `mkDerivation` function. I don't feel like this belongs into the generic builder.
