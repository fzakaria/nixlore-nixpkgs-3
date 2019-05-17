From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Fri, 17 May 2019 14:31:50 +0000
Message-ID: <61593.c493475262@nixpkgs.nixlore.dev>
In-Reply-To: <61593@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#issuecomment-493475262
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit to fix a dependency of hakyll on that branch.

The packages unmarked as broken often still don't build, but I think that's still fine.
