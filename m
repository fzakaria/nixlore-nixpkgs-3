From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patch kdelibs for CVE-2019-14744
Date: Wed, 02 Oct 2019 21:33:55 +0000
Message-ID: <70264.c537690975@nixpkgs.nixlore.dev>
In-Reply-To: <70264@nixpkgs.nixlore.dev>
References: <70264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70264#issuecomment-537690975
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually @ttuegel made a patch for that CVE in #70102 that went into 19.03, why not merge it to master too?

@gnidorah I didn't make the patch, it comes from upstream. I cherry-picked the changes from `release-19.03`, marked you as maintainer of both packages, and disabled the Hydra build.
