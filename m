From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Vulnerability rollup 11 (WIP)
Date: Wed, 30 Nov 2016 18:46:55 +0000
Message-ID: <20816.c263958662@nixpkgs.nixlore.dev>
In-Reply-To: <20816@nixpkgs.nixlore.dev>
References: <20816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20816#issuecomment-263958662
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure --

I usually work on these some in the morning and then some again in the evening. Sometimes I'll have one or more mass rebuild-triggering issues. Darwin is really sensitive to multiple world-rebuilds, because they only have a few machines and can't scale up like linux can.

I also like to do a bit of testing to make sure my changes don't break other packages.

To take care of these issues, I've been making a "rollup" branch which contains all my patches, making sure it looks good, and then merging all at once.

I open the PR because my NixOS testing tools work best with PRs :)
