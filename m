From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.texmath: fix ghc710x build inputs
Date: Wed, 07 Sep 2016 17:27:35 +0000
Message-ID: <18397.c245355890@nixpkgs.nixlore.dev>
In-Reply-To: <18397@nixpkgs.nixlore.dev>
References: <18397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18397#issuecomment-245355890
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Any idea why we need so many overrides for `ghc7.x`, I've noticed that a number of these are build flags that are not conditional (like this case) https://github.com/jgm/texmath/blob/master/texmath.cabal#L81
