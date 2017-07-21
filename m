From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS file for review requests
Date: Fri, 21 Jul 2017 17:52:31 +0000
Message-ID: <27499.c317068826@nixpkgs.nixlore.dev>
In-Reply-To: <27499@nixpkgs.nixlore.dev>
References: <27499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27499#issuecomment-317068826
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just get rid of .mention-bot and put that in CODEOWNERS for now? It looks like CODEOWNERS is a little bit more standardized than mention bot and besides I don't think mention bot is even working now.

> Since it's a single file, it will be the source of a large number of merge conflicts. E.g. a cherry-pick on the stable branch will become much more likely to fail.

Chromium repos solve this problem by having OWNERS throughout their tree. This at least means that you only have to deal with fairly small OWNERS files (although it does probably litter the structure a bit). Does GitHub support this?
