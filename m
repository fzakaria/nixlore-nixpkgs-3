From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 14:47:36 +0000
Message-ID: <27935.c320447722@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320447722
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Briefly, I think that a complex patch like this ought to have a real upstream proactively fixing flaws. There's more to maintaining this than resolving merge conflicts & keeping it compiling, imo.  Also note that the original patch would include various fixes in addition to the grsec/PaX stuff, so the forward-port really is a deficient product, even if spender and co somehow managed to create a perfect piece of software, suitable for use unchanged in perpetuity.

As far as the trademark thing is concerned, that's really more of a legal question, I don't know what the standard is exactly. I'd think that any user-visible module names, options, and package names should not contain the words grsecurity or PaX. Just calling this "unoffical grsecurity" seems to me akin to selling a carbonated cola flavoured beverage called "Unofficial Coca Cola".
