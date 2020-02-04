From: "cartazio" <cartazio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell deps that use backpack get mangled
Date: Tue, 04 Feb 2020 02:53:36 +0000
Message-ID: <40128.c581718231@nixpkgs.nixlore.dev>
In-Reply-To: <40128@nixpkgs.nixlore.dev>
References: <40128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40128#issuecomment-581718231
X-GitHub-Login: cartazio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theres a reasonably decent probability that (should all the details work out) the next minor / major releases of vector will use backpack to simplify the internal of vector while providing the same apis with improved extensibility.  (To be clear, I’m still futzing around with some prototypes to understand if there’s any blockers I’ve not anticipated)

I’m hoping to have some clarity on how effective this design direction is over the coming month or so and be able to do a release for everyone sometime in the next 6 months if this all works out as I hope. 

Since I use cabal I’m not impacted by this and other build systems having buggy support for ghc Haskell. But id like to still be friends with them after the next release of vector.  So I’d really appreciate it if this bug could be taken seriously. 

Also it’s a bummer that a really cool modularity feature isn’t supported.  

But seriously: please fix this.  Vector is widely used and I want to make sure it keeps on getting better. Not supporting backpack hurts the entire ecosystem and will suck for everyone.
