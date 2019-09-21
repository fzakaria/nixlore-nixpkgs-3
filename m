From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: powerline-hs
Date: Sat, 21 Sep 2019 12:20:11 +0000
Message-ID: <69192.c533793740@nixpkgs.nixlore.dev>
In-Reply-To: <69192@nixpkgs.nixlore.dev>
References: <69192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69192#issuecomment-533793740
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billksun Are you interested in trying to package this?  It will probably need to be packaged similarly to the other Haskell tools that don't come from Hackage.  A good example would be the `vaultenv` package.  Try grepping for `vaultenv` in nixpkgs to see how this is packaged.

If you're not interested in trying to package this, I (or someone else) could try to take a stab at it.

----------------------------------------------------------------------

However, it would be easier to package in nixpkgs if it was actually released to Hackage (and even better, stackage).  Would you be interested in trying to persuade the author to make a release to Hackage?
