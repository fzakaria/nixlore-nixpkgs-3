From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Put apple-source-releases in Hydra
Date: Sat, 12 Aug 2017 06:14:02 +0000
Message-ID: <25200.c321960662@nixpkgs.nixlore.dev>
In-Reply-To: <25200@nixpkgs.nixlore.dev>
References: <25200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25200#issuecomment-321960662
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function you refer to creates a set with attribute, platform pairs. Your example `iterm2` has `meta.platforms` specified, so I don't see how that piece of code is relevant. The functions `applePackage` and `appleDerivation` don't seem to be setting any meta at all so I think that's best fixed instead of using the solution from #25930.
