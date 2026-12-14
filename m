From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] optee: 4.7.0 -> 4.11.0, add new platforms
Date: Mon, 14 Dec 2026 23:31:14 +0000
Message-ID: <602133.c7717486412@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#issuecomment-7717486412
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214233114.jimsRk-ium4WipeydqrZsd27ObqQs229aKSa-5MU5fs@z>

> I'm glad to see support for RISC-V added here.
> 
> I'm a bit unclear over whether all 27 targets meet the bar for new packages, as described in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package :
> 
> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> 
> OP-TEE is already pretty niche (that I'm in!), do we know of many nixpkgs users of OP-TEE on automotive targets?
> 
> I think we can rely on users organically adding these targets as they need them.
> 
> The qemu targets are nice for testing.

Thank you for review, I also think that adding platforms on-demand would fit here better, will remove rn
