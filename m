From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack-1.6.3 needs unliftio-0.2.1.0
Date: Wed, 27 Dec 2017 13:57:14 +0000
Message-ID: <33097.c354117535@nixpkgs.nixlore.dev>
In-Reply-To: <33097@nixpkgs.nixlore.dev>
References: <33097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33097#issuecomment-354117535
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did Stack really publish a revision of all-cabal-hashes in which Stack doesn't compile?

What do you mean? As far as I understand it, `all-cabal-hashes` simply contains what it says – hashes of everything. And the version you pointed to contains `unliftio-0.2.1.0` alongside other versions of it.

I have no clue how `hackage-packages.nix` is generated (it would be helpful to have this explained in the headers of all auto-generated files 😊) but the point is that `unliftio-0.2.0.0` ended up there together with `stack-1.6.3` which has a lower bound of `0.2.1.0` on it.
