From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.2
Date: Tue, 29 Dec 2026 19:46:24 +0000
Message-ID: <584562.c8197771550@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-8197771550
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ schembriaiden sorry, I won't review this as things stand. See [@fgaz#ai-policy](https://github.com/fgaz#ai-policy)

It's a browser, known one in our "circles", had an alpha release announcement, and it's probably already used to launch arbitrary JS/wasm code by lots of people who are unaware this is outdated for 2 months now. Given that I would consider Ladybird to fall under this rule:

>Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one committer among the maintainers, who actively reviews, merges and backports updates. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

I think this situation is an edge case, because maintainers are free to reject LLM PRs at their discretion, but at the same time, this PR should be rapidly merged according to the intent of the rule. To unblock this, would it be helpful to split this PR into two? The update commit doesn't include an Assisted-by trailer, only the test one does.
