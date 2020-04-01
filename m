From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 21:15:31 +0000
Message-ID: <83909.c607493444@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607493444
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>That's fair, but now that I just up and did most of the repository, do you have an objection?

First of all, thanks for your effort.

Of course, the current state is not the state to merge (ofborg reports rebuilds right now, although fortunately very few). I would not ask anyone to do so much effort manually (and we know automated tooling based on hnix would have a few corner cases with failed evaluation), but as you have heroically done that, I am slightly in favour of merging it. But I remember people objecting to huge-churn global fix, and while I do not fully agree with them, I also do not have convincing arguments to make them in favour.

BTW, if you manually resolve conflicts, how many conflicts do you need to resolve (normalised per 24h, say)? This is a piece of data that was purely hypothetical in the previous discussions (as collecting this requires a lot of effort, we did not expect an effort like yours being done by hand), and would at least prevent the discussion of unquantified hypotheticals.
