From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll-contrib-hyphenation: jailbreak
Date: Sat, 22 Feb 2020 13:58:29 +0000
Message-ID: <80397.c589958758@nixpkgs.nixlore.dev>
In-Reply-To: <80397@nixpkgs.nixlore.dev>
References: <80397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80397#issuecomment-589958758
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, seems like the most important breakage comes from GHC 8.8: https://github.com/jaspervdj/hakyll/issues/754

I already fixed some errors, but didn't come through (partly because of lack of time, mostly because I have no real idea what I'm doing here). My progress is here: https://github.com/erictapen/hakyll/tree/ghc-8.8
