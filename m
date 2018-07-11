From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Wed, 11 Jul 2018 21:41:16 +0000
Message-ID: <43281.c404319617@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#issuecomment-404319617
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-07-11 14:05, Michael Raskin wrote:
> >What do you mean by generating summaries out of mailinglists?
> 
> Patches to mailing list sometimes get lost. A summary «we have this Git URL submitted as a pull request, these people approved, these are ofborg evaluation result» and a global overview of such summaries would probably become strictly more informative than Github after three months.

Ah. Not sure what I think of the mailing list approach. It does have its merits for sure.

> >Well they all *start* with needs:review, but I think many are in the "needs:work" phase of the review. If we had consistent tagging reviewers could just look at the needs:review list when they have time and we could properly judge how bad our PR-problem is.
> 
> Dismissing changes-requested reviews when no longer applicable could also be an option…

Yeah that has always bothered me.

> And WIP labels are used from time to time.

But usually not in the normal back-and-forth between reviewer and contributor.

> I would guess that the PR-problem is worse than you think, though. Then again, there is a nontrivial number of stuck PRs by project members (which are almost always a completely different kind of problem).

Yeah the non-trivial, infrastructure changing PRs are something different entirely.

> Well, if we used an actual issue tracker we would have separate trackers for separate things, but oh well.

I prefer tagging over separate trackers, but thats basically the same thing.


By the way could someone merge #43234? This is causing failures and considering that it'll have to go through staging I would like to merge that as quickly as possible. The patch is already upstream and it is a bug fix so that should be pretty uncontroversial.
