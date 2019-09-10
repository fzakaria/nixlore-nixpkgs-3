From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init maintainers/scripts/update-hackage
Date: Tue, 10 Sep 2019 13:06:39 +0000
Message-ID: <62105.c529925500@nixpkgs.nixlore.dev>
In-Reply-To: <62105@nixpkgs.nixlore.dev>
References: <62105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62105#issuecomment-529925500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really like for this part of the nixpkgs infrastructure to be done with a known script that can reliably generate `hackage-packages.nix`. The script can be changed to use the master branch of cabal2nix so updates can be made quickly.
