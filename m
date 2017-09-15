From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 15 Sep 2017 11:14:12 +0000
Message-ID: <27319.r63013395@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#pullrequestreview-63013395
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'll provide my (somewhat unhelpful) feedback, too. I haven't had the time to read, understand, and think about these modification in detail. I find it difficult to predict what kind of consequences these changes will have. In the past, we've merged changes to this code to fix problem A (and did), but then problem B emerged, and this chain of events has been going on like that for the last 2 years or so. It seems to me like someone will have to take a step back and think about overriding in Nix one more time, considering the big picture rather than trying to solve just one particular issue we recognize at this very moment. I might actually give it a shot, but it's not an easy problem as you all know.

Anyhow, I won't merge this PR because I don't have the problem that this code wants to solve. I realize some kind of  problem exists, but I just don't have it in practice, so I'm not motivated to get into the details of this PR.

At the same time, if someone else desperately wants this merged, then I won't object either.
