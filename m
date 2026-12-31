From: "ksio2124" <ksio2124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Thu, 31 Dec 2026 15:11:25 +0000
Message-ID: <583349.c8257716044@nixpkgs.nixlore.dev>
In-Reply-To: <583349@nixpkgs.nixlore.dev>
References: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349#issuecomment-8257716044
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR with the exact `rk3399`/`rk35xx`-aligned upstream patch (squashed to a single commit) and marked it ready for review.

- Matches the patch sent to `u-boot@lists.u-boot-project.org` (`<20261230030118.418535-1-jack@ksio2124.com>`).
- Hardware-tested on a 4 GiB ROCK64 v2 with rebuilt U-Boot `2027.01-rc5` booting NixOS (Linux 6.18.60); cross-build verified on nixpkgs `2026.10` (`ubootRock64` and `ubootRock64v2`).
- Also thanks for the heads-up on the RK3576 load-address series and UEFI option!

Ready for your review whenever you have a moment, @tomfitzhenry.
