From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Mon, 12 Aug 2019 02:04:29 +0000
Message-ID: <65724.c520282034@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-520282034
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With that patch applied, and now pushed, and since you've tested that yourself (BTW thanks for investing once more computing power into this) can we please merge now?
> EDIT: What say you @worldofpeace?

I think you might have seen my comment mid composition.
You'll have to be patient with me as I've had many submissions to review, so I had to circle back to complete it.

I'm thinking there's only one more issue, this needs to be a split package/multiple output derivation.
Mostly because @minijackson made it clear there's a commodity for just the `sequoia-pgp` package.

Please see the nixpkgs manual on this subject 
* https://nixos.org/nixpkgs/manual/#chap-multiple-output

and I'd recommend trying to figure out the appropriate outputs by examining the already built output of the current expression.
