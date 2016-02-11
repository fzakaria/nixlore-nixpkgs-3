From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc801: ChasingBottoms needs upstream fix, due to upper bounds
Date: Thu, 11 Feb 2016 11:10:32 +0000
Message-ID: <12735.c182812086@nixpkgs.nixlore.dev>
In-Reply-To: <12735@nixpkgs.nixlore.dev>
References: <12735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12735#issuecomment-182812086
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't see much value in opening this kind of ticket in the Nixpkgs repository. This is an upstream issue that should be fixed upstream. Once it is, we'll import the new version from Hackage automatically the next time `hackage2nix` is run. There is no manual interaction involved on our side. So from my point of view, this ticket doesn't serve any purpose and should IMHO have been opened upstream rather than here. Just my 2 cents.

Anyway, https://github.com/peti/nixpkgs/commit/a68ace81ca007bb21e10f0e2521116cbb8af1571 add the new version in `haskell-updates`. I'll merge to `master` ASAP.
