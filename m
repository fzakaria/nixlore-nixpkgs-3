From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: use upstream U-Boot
Date: Fri, 29 Nov 2019 15:49:42 +0000
Message-ID: <74580.c559829133@nixpkgs.nixlore.dev>
In-Reply-To: <74580@nixpkgs.nixlore.dev>
References: <74580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74580#issuecomment-559829133
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only ever tested this on a non-NixOS machine, which seems to have a misconfigured sandbox.

The patch has not been submitted upstream yet. I wanted to get it reviewed here first. In particular, I was wondering I should apply the same fix to the RK3288. I know @samueldr and @lheckemann have/had RK3288 devices, but my guess is that they haven't needed this fix because armv7l kernels are much smaller.
