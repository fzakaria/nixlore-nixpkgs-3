From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Export haskellSrc2nix, hackage2nix. Prefer local builds. Name arg optional.
Date: Sun, 05 Feb 2017 21:30:35 +0000
Message-ID: <22471.c277551087@nixpkgs.nixlore.dev>
In-Reply-To: <22471@nixpkgs.nixlore.dev>
References: <22471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22471#issuecomment-277551087
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti good points, and I agree that there are some naming issues, and we should definitely avoid name collisions. `nixFromHackage` and `nixFromCabal` maybe (c.f., `builtins.fromJSON`)?  

I think these functions are useful, though. I've used variants of the one currently called `haskellSrc2nix` in many of my Haskell projects, and it would be nice if it was exported here so that I don't have to redefine it over and over again. 

I can take a stab at those changes, if you care to share  your concerns with me.
