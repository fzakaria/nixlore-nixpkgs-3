From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Node2nix: switch to community-maintained fork
Date: Tue, 10 Mar 2020 20:52:34 +0000
Message-ID: <82228.c597308687@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228#issuecomment-597308687
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just integrated most of the open pull requests into node2nix. That includes all the pull requests that got merged into the fork already.

I still have some small documentation improvements that I want to make, some dependency updates and few QA tests with projects that I cannot release publicly.

Unfortunately, I have not been able to work much on node2nix or any open source project in the last few months due to personal issues, as you might be able to observe by checking my Github activity or blog.

Anyway, my schedule is now mostly cleared up and I can have a 1.8.0 version released by the end of this week.

I can also do the update in Nixpkgs to use provide newly generated expressions with 1.8.0, if it still desired to use that.

Anyway, I leave that decision open to the community. For me personally, it does not matter much what is used in Nixpkgs because I mostly use node2nix on project level and that is my main motivation to develop it.
