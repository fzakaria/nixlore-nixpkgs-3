From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Fri, 18 Aug 2017 12:00:30 +0000
Message-ID: <27743.c323335224@nixpkgs.nixlore.dev>
In-Reply-To: <27743@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#issuecomment-323335224
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs is a big repository with expressions for tens of thousands of packages, not a regular repository describing a single piece of software. Navigating the history is already though and having commits for details on how an expression changes is just noise. Its important that changes are bundled, e.g. when needing to revert them.

@FRidh Wouldn't it make sense to enable the squashing option from GitHub mentioned in the blog for this repository in this case? (https://github.com/blog/2141-squash-your-commits)
This way the Merger could just decide if squashing all commits of a PR should be done or even be very strict about it and force this paradigm for all PRs independent of what the contributor has done.
