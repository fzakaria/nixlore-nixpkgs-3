From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgrest: dontCheck
Date: Sat, 04 Feb 2017 15:23:06 +0000
Message-ID: <22407.c277452699@nixpkgs.nixlore.dev>
In-Reply-To: <22407@nixpkgs.nixlore.dev>
References: <22407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22407#issuecomment-277452699
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Are you certain you are using the latest master branch from nixpkgs ? The haddock issue should already be fixed in the master branch thanks to the `dontHaddock` wrapper.

I have also made a PR to re-enable `swagger2` hydra build. So in the next couple of days, we will know for sure if this is a `darwin` specific issue. 

As an extra note, this `haddock` issue is fixed in `ghc-8.0.2` which will be the default `8.0.x` compiler soonish (as soon as the LTS-8 is out)
