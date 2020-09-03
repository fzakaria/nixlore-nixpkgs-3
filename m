From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 03 Sep 2020 19:05:42 +0000
Message-ID: <43795.c686699806@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-686699806
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to make this merge take even longer, but I think one feature that might be good to have would be for `cabal2nix` to have an option to generate nix expressions that could be used to build a static executable; otherwise, it looks like manually editing the generated nix expression would be required.
