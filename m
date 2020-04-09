From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak tensorflow haskell 1
Date: Thu, 09 Apr 2020 01:44:36 +0000
Message-ID: <84720.r390439794@nixpkgs.nixlore.dev>
In-Reply-To: <84720@nixpkgs.nixlore.dev>
References: <84720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84720#pullrequestreview-390439794
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I'll continue to merge these PRs for you, but I'm worried about two things:

1. The upstream tensorflow-haskell repo looks somewhat dead.  There seem to be a bunch of useful PRs sitting around that no one is merging.  There doesn't appear to be anyone working on updating tensorflow-haskell for tensorflow-1.15.
2. I guess eventually nixpkgs will drop support for tensorflow-1?  And at that point, tensorflow-haskell just won't be able to be compiled, unless it gets support for tensorflow-2?

If upstream doesn't merge your PRs in a timely manner, maybe you should just fork tensorflow-haskell?  Maybe you'd be able to find a community of people willing to work on it?

Alternatively, I think there is already a good community around hasktorch, if you'd be interested in using that instead.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
