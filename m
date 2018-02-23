From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security update for libtiff
Date: Fri, 23 Feb 2018 15:19:41 +0000
Message-ID: <35396.c368038281@nixpkgs.nixlore.dev>
In-Reply-To: <35396@nixpkgs.nixlore.dev>
References: <35396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35396#issuecomment-368038281
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making us aware of this. :+1: 

Two things:
 - `staging-17.09` was a temporary branch that was used during the freeze of 17.09. I've deleted it.
 - Please use `cherry-pick -x` to backport commits to retain a reference to the commit that was cherry-picked.

I've cherry-picked and pushed that commit.
