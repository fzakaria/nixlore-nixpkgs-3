From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll-contrib-hyphenation: jailbreak
Date: Tue, 18 Feb 2020 02:16:16 +0000
Message-ID: <80397.c587240940@nixpkgs.nixlore.dev>
In-Reply-To: <80397@nixpkgs.nixlore.dev>
References: <80397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80397#issuecomment-587240940
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Personally I think making an upstream PR every time a bound is broken is kind of a waste of time, as it takes a non-trivial amount of time to do, with not much of a benefit, especially with Haskell where in most cases you just get a compilation failure if it truly doesn't work with the version we have. I think in the future we should jailbreak all packages by default so we never have to worry about this kind of thing
