From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Thu, 31 Oct 2019 16:01:26 +0000
Message-ID: <72057.c548446593@nixpkgs.nixlore.dev>
In-Reply-To: <72057@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#issuecomment-548446593
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It does concern me that a lot of the things I maintain have musl support added which I now have to maintain. And I don't really know a thing about musl so I may end up breaking this regularly if you don't co-maintain this. Thoughts?
> 
> @worldofpeace I understand your concern. I'm happy to help co-maintain the musl parts.
> 
> If you have some changes that need to go through that break musl support, that is also OK (given that it isn't currently expected to have top-tier support); you can ping me and I will fix the fallout.
> 
> @matthewbauer, @Ericson2314 and @dtzWill are also interested in having good musl support because it makes our use cases of static binaries and cross compilation easier, so there will be multiple people around to help with musl-related things.
> 
> For #43795 and https://github.com/nh2/static-haskell-nix I am building out CI that can notice when any of the musl stuff I use breaks, to make maintaining them in good state easier. I will also be working in the future to make ofborg and/or Hydra help with that.

Ah ok, thank goodness actually :smile: That's precisely what I hoped was going on.

From my purview it was a lot of changes going through and I wasn't involved in the discussion behind them, so I was a bit concerned. But it sounds perfectly reasonable.
