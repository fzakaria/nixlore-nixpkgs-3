From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.21.1 -> 0.22.0
Date: Sat, 11 Aug 2018 16:04:40 +0000
Message-ID: <44882.c412284427@nixpkgs.nixlore.dev>
In-Reply-To: <44882@nixpkgs.nixlore.dev>
References: <44882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44882#issuecomment-412284427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! :)

> I'm not sure why you made the all-packages.nix change, but I don't have much of an opinion about that either way. The old way had the advantage/disadvantage that an override to crawl would automatically propagate to crawl-tiles.

We had some discussion on this topic: https://github.com/NixOS/nixpkgs/pull/42766 (outdated branch).
Although I personally have no preference on how it will be better.

> By the way, stuff like code, filenames etc. is usually enclosed in backticks in markdown, like this: `init.txt` (init.txt). You can also enclose larger code segments in three backticks:

Thanks! I'll keep that in mind. I'm just a little bit lazy for quality markup  :smiling_imp:

> That sounds like it really should be a user-configuration and not part of the package. It would be best to fix that. But if its not a regression and you don't want to spend the time, I'm happy with the PR as-is.

I'm afraid I'm not ready to do that (at least for now) :expressionless: I will be pleased if you would accept PR as is :sunglasses:
