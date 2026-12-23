From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] audiobookshelf: 2.39.0 -> 3.0.0
Date: Wed, 23 Dec 2026 03:58:52 +0000
Message-ID: <605645.c7978630306@nixpkgs.nixlore.dev>
In-Reply-To: <605645@nixpkgs.nixlore.dev>
References: <605645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605645#issuecomment-7978630306
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly a bit more aggressive with backports these days given the state of security patching. It's possible we could get through 26.11 without having to backport audiobookshelf, or wait until we do have an actual security patch, but I took the chance and moved forward with the merge.

If you feel strongly enough @booxter we can revert this PR. I still think it's probably best to keep audiobookshelf up to date in both branches, but we can defer until a potential later security release if you prefer.
