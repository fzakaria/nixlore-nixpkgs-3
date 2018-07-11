From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Wed, 11 Jul 2018 21:05:53 +0000
Message-ID: <43281.c404309170@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#issuecomment-404309170
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>What do you mean by generating summaries out of mailinglists?

Patches to mailing list sometimes get lost. A summary «we have this Git URL submitted as a pull request, these people approved, these are ofborg evaluation result» and a global overview of such summaries would probably become strictly more informative than Github after three months.

>Well they all *start* with needs:review, but I think many are in the "needs:work" phase of the review. If we had consistent tagging reviewers could just look at the needs:review list when they have time and we could properly judge how bad our PR-problem is.

Dismissing changes-requested reviews when no longer applicable could also be an option… And WIP labels are used from time to time. I would guess that the PR-problem is worse than you think, though. Then again, there is a nontrivial number of stuck PRs by project members (which are almost always a completely different kind of problem). Well, if we used an actual issue tracker we would have separate trackers for separate things, but oh well.

>Not sure what you mean by that. The full ofBorg testsuite?

No, checking that a minor package update doesn't break any reverse dependencies.
