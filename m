From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] np2kai: init at 0.86rev22
Date: Thu, 04 Jun 2020 15:06:43 +0000
Message-ID: <68328.c638911149@nixpkgs.nixlore.dev>
In-Reply-To: <68328@nixpkgs.nixlore.dev>
References: <68328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68328#issuecomment-638911149
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, the derivation has been kinda growing over time sadly.

> - Is there a reason to still support SDL v1?

It has been requested and re-introduced upstream with rev22, I wanted to support it just in case anyone needs it. [Feature request in question here.](https://github.com/AZO234/NP2kai/issues/78)

> - Is there a reason to not use cmake with the default flags and commands?

I'm afraid you're looking at the current master, which hasn't found its way into a tagged release yet. [Rev22](https://github.com/AZO234/NP2kai/tree/rev.22#build-and-install) still uses all the manual configure & makefile kerfuffle. I'll *gladly* look into simplifying everything with cmake once a rev23 is released ofc!
