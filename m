From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Sat, 14 Mar 2015 10:02:41 +0000
Message-ID: <5529.c80252610@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-80252610
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I can add a general remark, it would help me if a PR could be merged faster, and if the PR is then being fixed upstream. If a PR is expected not to break stuff, a faster merge would avoid the cumbersome rebasing of the PR to upstream changes that affect it.

Also, I guess for someone with direct commit access, it's sometimes easier to just fix stuff instead of going through the review-comment-change-review loop all the time.

Splitting a large PR into several smaller pieces would just increase the overhead for maintenance, I think, especially if they all need to be reviewed independently. For example for that PR, it would result in over a 100 individual PRs that I would have to ask people to review, and that I would have to manage.

Lastly, if my further work depends on the changes of a pending, yet to be merged PR, then I personally quickly run into a git-branch nightmare. While working on a larger project, it seems like I always end up with circular dependencies between the git branches. So if I could get stuff upstream faster, it would just help me to avoid the time intense git-branch disentanglement.

Although it's a far stretch, but I guess the findings of the differential synchronization algorithm (https://neil.fraser.name/writing/sync/) also apply here---high frequency, small changes just reduce the overall work to be done (https://www.youtube.com/watch?v=S2Hp_1jqpY8 47:00).

Don't get me wrong, I do not want to complain! I really appreciate all your efforts with integrating my changes, and your enormous work on NixOS in general! It is just a thought ;).
