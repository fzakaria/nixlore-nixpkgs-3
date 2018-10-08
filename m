From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: add support for recommended packages, add joncojonathan to maintainers
Date: Mon, 08 Oct 2018 19:43:23 +0000
Message-ID: <48010.c427956199@nixpkgs.nixlore.dev>
In-Reply-To: <48010@nixpkgs.nixlore.dev>
References: <48010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48010#issuecomment-427956199
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think my job as a reviewer is it to hold the people whose contributions I review to a high standard. I make plenty of mistakes when contributing myself and appreciate when the people reviewing my code do the same. Unfortunately there are no clear review guidelines for nixpkgs, so someone else may review differently. Fixing a commit message should not take very long. Maybe the first time it does, but aferwards you'll know your tooling better. I hope I don't sound antagonistic, I'm grateful for your contribution.

These rules aren't in the contribution guide, but they are [general git convention](https://chris.beams.io/posts/git-commit/). It couln't hurt to mention that in the contribution guidelines though.

Thanks for fixing the punctuation. The commit messages are still not in imperative ("`add`" instead of "`added`") and you added a merge conflict I don't understand though (you can also drop that with an interactive rebase).
