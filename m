From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.maintainers: maintainer is now a set
Date: Sun, 11 Feb 2018 14:41:01 +0000
Message-ID: <34842.c364756384@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842#issuecomment-364756384
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @grahamc. 

So, the goal is indeed to have a set of sets, instead of what is in this PR. Regardless, I think this PR can be used to test the required changes to Hydra. Therefore, I propose
1. use this PR (merge it or keep this branch) so
2. we can fix Hydra
3. and then rewrite this PR or https://github.com/NixOS/nixpkgs/pull/31739 to have the set of sets.
