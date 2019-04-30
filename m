From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add common packages to Nixpkgs
Date: Tue, 30 Apr 2019 17:03:32 +0000
Message-ID: <60005.c488033496@nixpkgs.nixlore.dev>
In-Reply-To: <60005@nixpkgs.nixlore.dev>
References: <60005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60005#issuecomment-488033496
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to package the latest, stable version of all of the world’s open source software with a living maintainer

In `nixos-stable` or in `nixpkgs-stable`? The reason I am asking this is that the former is an actual stable release that has seen more testing whether the latter is rolling, which requires asymptotically an infinite amount of work to stay at the latest. I would much rather we spend time on say quarterly releases than rolling, because all the integration testing that is needed takes away from time that could be spend on actual improvements.
