From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: added gimp development version
Date: Sat, 10 Jan 2015 14:14:53 +0000
Message-ID: <5647.c69457163@nixpkgs.nixlore.dev>
In-Reply-To: <5647@nixpkgs.nixlore.dev>
References: <5647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5647#issuecomment-69457163
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c: I don't "insist on making nixpkgs less useful [...]" (hey, that sounded like a really loaded question!). I just think having git HEAD snapshots in addition to latest stable releases is a bad idea in general. If we disagree then that's OK. I just wanted to share my opinion.

Maybe it was not because of what you wrote, but just because you were
the first one to reply, but your explanation looked like you were 
describing a universal consensus, and I somewhat went overboard with the
opposite side of the everlasting arguments.

Sorry if I wrote something too loaded or too emotional.

> @flosse: Ok. I see. Maybe that can be solved by adding something extra to preConfigure?
> 
> Btw, if this is going to be merged, please use a "git describe"-like version number (base-version '-' number-of-commits-since-base-version, e.g. 1.2.3-101), so that the relation to the stable release is obvious. I don't think we want to se this when querying packages:
> 
> ```
> package-1.2.3
> package-a53df89
> ```
> 
> Because there is no way of knowing what the 2nd package is, unless you have the git repo.

Yes, this is a good idea, thanks.

I usually try to mark it as a VCS version, and add a date of the
snapshot, but I probably like your idea better.
