From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: Enable perl modules needed for RSS image fetch
Date: Fri, 15 Mar 2019 08:41:46 +0000
Message-ID: <57629.c473203176@nixpkgs.nixlore.dev>
In-Reply-To: <57629@nixpkgs.nixlore.dev>
References: <57629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57629#issuecomment-473203176
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a bit _more_ annoying with Nixpkgs — we also have a vaguer set of goals so the tradeoffs are hard to even enumerate from time to time…

Committers currently have direct push access to all Nixpkgs branches (force-push is blocked on all branches anyone cares about). It is OK to merge PRs via manual cherry-picking or merging and pushing. It is OK to volunteer to do a backport via direct cherry-pick+push. It is expected that committers create PRs for large change; there is no real consensus on small fixes, so many committers push these directly.

Maybe some day improved tooling will change all this.

We also have a problem of taking too long to review _some_ PRs (sometimes for random reasons), and the number of open PRs slowly creeps up. There are some people who do great work fighting this; last few times I tried, I burned out on that task.

For 18.09 you said you had already tested a slightly different change, so I waited to merge the different PR as it was less effort for me — thanks for the backport PR.
