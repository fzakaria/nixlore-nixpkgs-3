From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Tue, 31 Mar 2020 20:39:26 +0000
Message-ID: <75827.c606862159@nixpkgs.nixlore.dev>
In-Reply-To: <75827@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#issuecomment-606862159
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the discrepancy between my builds and ofborg has been that my branch is reliably built, but the build breaks when this commit is cherrypicked on master. Just a heads-up for myself -- maybe someone else with a long-running PR will need to hear this, too.

I've finally gotten around to getting this fixed for nixos (reaching parity with ofborg errors). Something to be aware of is that the PRs @eadwu found did *not* get merged into pytorch-1.4.1, so the patches are still required to get this built. I've bumped the comments on those patches so that they are reexamined for v1.5.0. I've also taken myself off of the maintainer list for the time being as 2020 is looking pretty hectic for me. Luckily, a lot of you are investing time in this PR, so please try bumping to 1.5.0-rc1 when you can.
