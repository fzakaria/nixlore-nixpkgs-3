From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.03 highlights
Date: Mon, 02 Mar 2020 23:43:55 +0000
Message-ID: <79180.c593680969@nixpkgs.nixlore.dev>
In-Reply-To: <79180@nixpkgs.nixlore.dev>
References: <79180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79180#issuecomment-593680969
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I like that, but at least a rough information about the type of issues should be in the release notes, I believe, so users don't have to dig up the tracking issue, then follow that to the real issue and read through possible 50+ comments just to figure out how bad these issues are.

I agree with 

> Linux kernel is updated to branch 5.4 by default (from 4.19). Users of Intel GPUs may prefer to explicitly set branch to 4.19 to avoid regressions for some hardware variants, including random freezes and power management issues. See #78713 for more details.

completely, but let's not make it #78713, but instead a highly informational issue that also tracks the problems getting fixed.
