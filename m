From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: apply patches for CVE-2019-1363 and CVE-2019-13638
Date: Sun, 28 Jul 2019 10:06:28 +0000
Message-ID: <65498.c515749833@nixpkgs.nixlore.dev>
In-Reply-To: <65498@nixpkgs.nixlore.dev>
References: <65498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65498#issuecomment-515749833
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nitpick: `fetchurl` from cgit probably won't keep its hash for long.
> 
> > cgit v1.0-41-gc330
> 
> A this is involved in stdenv bootstrapping, the best approach I see ATM is to just put the patches into nixpkgs (they're quite short).

Thanks, Will work on that now.
