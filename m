From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universum 1.6.0 is no longer broken
Date: Mon, 14 Oct 2019 12:32:29 +0000
Message-ID: <71094.r301274176@nixpkgs.nixlore.dev>
In-Reply-To: <71094@nixpkgs.nixlore.dev>
References: <71094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71094#pullrequestreview-301274176
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@serhiip Thanks for fixing `universum`!

I made two suggestions above.  After you make those two corrections, we should be able to get this merged.

Also, I've tested that `universum-1.5.0` does actually compile (other than the broken doctests).

------------------------------------------------------

_edit_: Oh yeah, also it looks like there is a merge conflict in `pkgs/development/haskell-modules/configuration-common.nix`.  Can you rebase this PR back on the top of the `haskell-updates` branch?
