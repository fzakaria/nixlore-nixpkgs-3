From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Wed, 11 Jul 2018 20:54:42 +0000
Message-ID: <43281.c404306088@nixpkgs.nixlore.dev>
In-Reply-To: <43281@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#issuecomment-404306088
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, Gitlab is better because you can have a NixOS test for ofborg-Gitlab integration! Of course, having a bot generate and upload summaries out of mailing list would probably work better than Github if only because scraping a mailing list enforces a proper model of operation.

What do you mean by generating summaries out of mailinglists?

> I think _most_ of PRs are need:review by default, the rest are either [WIP] or match some needs: tag. And we don't have a clear idea what to do with issues, that's true.

Well they all *start* with needs:review, but I think many are in the "needs:work" phase of the review. If we had consistent tagging reviewers could just look at the needs:review list when they have time and we could properly judge how bad our PR-problem is.

> And of course we cannot even try a lot of nice workflows because «oh and run the full testsuite» requires insane amount of buildpower…

Not sure what you mean by that. The full ofBorg testsuite?
