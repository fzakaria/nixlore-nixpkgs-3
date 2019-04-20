From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: make compatible with latest dtc
Date: Sat, 20 Apr 2019 05:30:53 +0000
Message-ID: <59804.c485060244@nixpkgs.nixlore.dev>
In-Reply-To: <59804@nixpkgs.nixlore.dev>
References: <59804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59804#issuecomment-485060244
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of fixing the older dtc version, I changed this PR to apply a patch to U-Boot to make it compatible with the latest dtc. This builds correctly, but I have not verified that it actually boots.
