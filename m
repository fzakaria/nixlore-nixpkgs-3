From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.webkitgtk3 build failure
Date: Tue, 31 Mar 2015 16:08:07 +0000
Message-ID: <7108.c88145530@nixpkgs.nixlore.dev>
In-Reply-To: <7108@nixpkgs.nixlore.dev>
References: <7108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7108#issuecomment-88145530
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked 01271bf6faa262d1185e9a2e12307ac0f384a8c3 and b265610a016d2ee5f71daaa12031714a530379d0 into the `haskell-updates` branch as 90d873182467932160c4f248b14763f572bcd4b6 and 614900afa0ba9abda9755440ec9098955a12517d. I'll merge those to `master` once the test builds at http://hydra.cryp.to/jobset/nixpkgs/haskell-updates are through.
