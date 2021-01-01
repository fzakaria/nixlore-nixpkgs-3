From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Fri, 01 Jan 2021 20:02:44 +0000
Message-ID: <78810.r560602748@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#pullrequestreview-560602748
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR and it's predecessor has been waiting for a long time and has seen a fair bit of community involvement. As far as I followed the discussion the only current issue  (besides a trivial merge conflict) is the increase in closure size, due to lack of duplication in `yarn.nix`.

As the metric for the problem is not the size of the Nixpkgs git repository but the size of the resulting tarball, I'd say this is a problem that could still be solved after this PR is merged.

So I'd vouch to get this merged. It is already getting used by people, it is getting maintained. Both of it would be easier if #78810 would be merged. I won't do it myself though, as I only recently aquired the commit bit and don't trust my judgement enough on this controversial PR.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
