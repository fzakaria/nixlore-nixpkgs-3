From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.numpy: 2.5.5 -> 2.6.0
Date: Wed, 30 Dec 2026 19:09:52 +0000
Message-ID: <608874.r6565127594@nixpkgs.nixlore.dev>
In-Reply-To: <608874@nixpkgs.nixlore.dev>
References: <608874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608874#pullrequestreview-6565127594
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the quick fix! Looks good to me now. I cherry-picked the changes onto nixpkgs-unstable and built scipy, numpy, matplotlib and numba on x86_64-linux, which worked fine.

There is also an upstream issue for numpy 2.6.0 support: https://github.com/numba/numba/issues/11084

Reviewed-by: kilianar <kilianar@users.noreply.github.com>
