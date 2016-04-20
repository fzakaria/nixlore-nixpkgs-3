From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2+ weeks
Date: Wed, 20 Apr 2016 18:04:34 +0000
Message-ID: <14595.c212538287@nixpkgs.nixlore.dev>
In-Reply-To: <14595@nixpkgs.nixlore.dev>
References: <14595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-212538287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would have been nice to get closure-size pass the full battery of tests before merging.

I would've preferred that, but it turned out to be infeasible. The branch was running for years, and changes on master were continuously breaking it, little by little. There were only a handful of people I managed to get interested enough to contribute to it nontrivially (until it got merged). Therefore on NixCon we agreed to merge it even if not in perfect state, as people have the release as fallback... and since then I even lagged with it a few months longer than planned.
