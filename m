From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Wed, 12 Sep 2018 11:24:51 +0000
Message-ID: <45644.c420613539@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420613539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, then it's a good thing to learn :)
You have to use `git cherry-pick -x` on the `release-18.09` branch. Also see https://nixos.org/nixpkgs/manual/#idm140737315686368.
And then, make sure to select `release-18.09` when making the PR.
Btw, I think `git cherry-pick` accepts commit ranges.
