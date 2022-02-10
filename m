From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not run under nixos
Date: Thu, 10 Feb 2022 14:37:10 +0000
Message-ID: <73051.c1034996031@nixpkgs.nixlore.dev>
In-Reply-To: <73051@nixpkgs.nixlore.dev>
References: <73051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73051#issuecomment-1034996031
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant: 61642e8b065235ac8adf08e5ff59789ff3f818dd where pymc3 is marked as broken.

I just created a [personal overlay](https://github.com/dpaetzel/overlays/blob/master/flake.nix#L117) for pymc 4.0.0b2, parts of which can maybe be salvaged for reintroducing a working version of pymc to Nixpkgs? Note that for 4.0.0b2, a handful of things have to be packaged which I did rather naïvely. I also did not perform extensive tests whether everything works yet (and don't have time to do so right now) which is why I haven't created a proper PR.
