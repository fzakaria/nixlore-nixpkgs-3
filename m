From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 21 Jun 2019 02:32:53 +0000
Message-ID: <43795.c504266116@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-504266116
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, what a great response, I didn't expect that to go so quickly. Time to order the server!

@nomeata @fosskers @domenkozar Thanks!

> and hoping that eventually all this will become available upstream and not being its own big project

@nomeata For sure, but we'll have to see to what extent Hydra / cache.nixos.org want to build and host multiple ghc builds (e.g. with and without `integer-simple`), and so on, so having some infrastructure that _guarantees_ those being built seems like a good idea.

> 350€/year? Can you get a reasonably potent machine for that?
> I’m sure there’s enough companies interested in that feature that you can go up to 1000€/year and we chip in some money.

@Profpatsch Gotta start lean :) I just ordered a dedicated Xeon E3-1245V2 with 16 GB RAM and 2x3TB disk for 30,77 €/month from Hetzner.
