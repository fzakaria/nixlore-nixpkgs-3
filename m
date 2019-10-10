From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pantheon: use latest vala
Date: Thu, 10 Oct 2019 13:56:53 +0000
Message-ID: <70890.c540597542@nixpkgs.nixlore.dev>
In-Reply-To: <70890@nixpkgs.nixlore.dev>
References: <70890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70890#issuecomment-540597542
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like a good idea.
> 
> I just need a clarification: let's say a curated application don't compile with the latest vala, should we submit it with a specific vala version (e.g. vala_0_40) or should we try to fix it to work with the latest vala ?

So if it doesn't compile with latest vala we should firstly submit an issue upstream with the issues.
A lot of them are pretty simple breaks and I'd be happy submit patches for them.
And yes, if the particular applications just fails the proper LTS `vala_0_40` should be used.
Any greater issues and I'd just pause the PR and wait for upstream's action.

And that really depends if the particular author wants to take action to support third-parties, i.e they won't get revenue directly from Appcenter. Though I've never ran into that being an issue.
