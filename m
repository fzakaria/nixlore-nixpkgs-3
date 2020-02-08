From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: 0.12.2 -> 0.13.0
Date: Sat, 08 Feb 2020 21:11:09 +0000
Message-ID: <79565.c583777284@nixpkgs.nixlore.dev>
In-Reply-To: <79565@nixpkgs.nixlore.dev>
References: <79565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79565#issuecomment-583777284
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a `0.13.1` with bugfixes: https://github.com/Canop/broot/releases.  This thing seems to get a release every couple days. 

I happen to have a change targeting the `staging` branch that's changing the cargoSha256 for the newer fetchcargo behavior: https://github.com/NixOS/nixpkgs/pull/78501

This is going to cause some merge conflicts, since this package is one of the 8 packages that does use the newer fetchcargo implementation.  If this gets merged to master before staging hits I'll do the work to rebase and fix merge conflicts again. 

CC @zimbatm
