From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rework the knot-tying code for defining Haskell packages.
Date: Fri, 09 May 2014 18:45:47 +0000
Message-ID: <2576.c42699972@nixpkgs.nixlore.dev>
In-Reply-To: <2576@nixpkgs.nixlore.dev>
References: <2576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2576#issuecomment-42699972
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I wondered about is whether cabal2nix should add an `extensionFun ? (self : super : super)` argument to every generated expression so that it's easy to modify a build by means of overriding that function? This would make some of those `enableXYZ` arguments that we are passing around a lot superfluous.

Anyway, thanks a lot for your changes (and for the detailed documentation, too)!
