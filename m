From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikit-build: fix test bug on python3.8
Date: Sat, 28 Mar 2020 00:44:50 +0000
Message-ID: <83526.c605369528@nixpkgs.nixlore.dev>
In-Reply-To: <83526@nixpkgs.nixlore.dev>
References: <83526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83526#issuecomment-605369528
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks!  Can you send the backport PR?  Just run `cherry-pick -x` branched off of `release-20.03`, then send a PR with `[20.03]` in the title, like this one for example:

https://github.com/NixOS/nixpkgs/pull/83550
