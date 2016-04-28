From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Thu, 28 Apr 2016 16:11:30 +0000
Message-ID: <14568.c215480346@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-215480346
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@astsmtl Personally, I think it is ready to merge.
It would be nice to have confirmation that it solves @taku0 problem with `uim`, and maybe also to gather a few more opinions to be sure it is the approach we want to stick with before merging.

Speaking of that, I noticed in the manual that mass rebuild PR should be made against `staging`, should I close this one and open a new PR against `staging`?
