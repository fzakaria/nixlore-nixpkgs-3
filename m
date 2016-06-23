From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix #16292
Date: Thu, 23 Jun 2016 15:46:54 +0000
Message-ID: <16399.c228093579@nixpkgs.nixlore.dev>
In-Reply-To: <16399@nixpkgs.nixlore.dev>
References: <16399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16399#issuecomment-228093579
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about using --set instead of --prefix?

I think that would be fine for now. Technically, we need a way to merge `loaders.cache` files because the dependencies can change at runtime. (For example, if you use a theme with SVG icons, `librsvg` must be included in `loaders.cache`.)

> I pushed over the branch, but I don't think I can reopen the pull request.

GitHub won't let me re-open it because you pushed over it. I don't know why they have that restriction. Go ahead and make a new one; tag me in it and I'll take a look. Thanks!
