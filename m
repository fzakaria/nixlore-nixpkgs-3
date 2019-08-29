From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hlint: refresh ghc-lib-parser override and jailbreak
Date: Thu, 29 Aug 2019 12:03:43 +0000
Message-ID: <67678.c526154629@nixpkgs.nixlore.dev>
In-Reply-To: <67678@nixpkgs.nixlore.dev>
References: <67678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67678#issuecomment-526154629
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at this as well, and I am not sure why the override and jailbreak are needed.

It looks like the most recent release of [`hlint`](http://hackage.haskell.org/package/hlint-2.2.2) (2.2.2) still uses `ghc-lib-parser ==8.8.0.20190723`, so I think the current configuration for `hlint` should be kept.
