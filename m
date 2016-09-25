From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Sun, 25 Sep 2016 03:12:59 +0000
Message-ID: <17407.c249399994@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-249399994
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number of PR increased recently, mainly due to the very close release of 16.09.
Of course a very high number of PR get merged, but the total number of PR tends to increase and its very easy for non-trivial PRs to get lost in the flow and rot.

Methods are indeed nice, but maybe there is maybe something to do on the human level to improve the situation until a consensus for the method is found.
It is such a waste to see interesting PRs sinking in the abyss of the PR list, and it is also probably quite a motivation loss for the contributor that opened the PRs.

https://github.com/NixOS/nix/pull/329#issuecomment-158507518 is an example of what we should try to avoid at all costs.

Here a few propositions that I hope are not controversial:
- When the number of open PR grows too fast, ask community members via the ML or any other appropriate channel to focus some of their effort on reviewing/merging PRs.
- A bottleneck is the low number of people that can review and approve the PRs, especially when the changes are not a simple package update.
  It would be nice that when they have too much PR to review, current maintainers had a way to invite contributors they think have enough experience and knowledge about a certain topic to be PR mergers too.
- Add documents explaining how to review PRs and how to become a PR merger.

To make it short, there could be actions to increase the number of PR reviewers/mergers so it can fits the number of contributions.
