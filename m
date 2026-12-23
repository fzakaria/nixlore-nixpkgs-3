From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] audiobookshelf: 2.39.0 -> 3.0.0
Date: Wed, 23 Dec 2026 05:25:17 +0000
Message-ID: <605645.c7980703868@nixpkgs.nixlore.dev>
In-Reply-To: <605645@nixpkgs.nixlore.dev>
References: <605645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605645#issuecomment-7980703868
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, this particular change did not break _my_ workflow, though I had to sit down and validate that nothing in this release broke me, considering a major version bump and what I saw in the release notes. But I also wondered why I even had to go through it while seemingly on a stable branch, which is why I commented.

I don't think we should revert since it's already out. If it were not, I would suggest to hold off and see if we need a security change later. (If so, we could consider a cherry pick instead of a wholesale upgrade.)
