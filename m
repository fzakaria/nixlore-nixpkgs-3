From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport haskell backpack and profiling fixes
Date: Sat, 08 Sep 2018 11:08:34 +0000
Message-ID: <46163.c419633750@nixpkgs.nixlore.dev>
In-Reply-To: <46163@nixpkgs.nixlore.dev>
References: <46163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46163#issuecomment-419633750
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a mass-haskell rebuild. I created the relevant hydra jobset already and the cache is mostly populated.

There's been some discussion around this lately so it might have changed, but in the past we've just merged major rebuilds into staging (or, for haskell, haskell-updates), then when the relevant jobset stabilized and binaries uploaded anyone could just merge it into master or the relevant release branch. Since we're still in release prep mode I didn't want to just merge in churn unwarned, though.
