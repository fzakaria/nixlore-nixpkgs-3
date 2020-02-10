From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-gdkx11: restrict to versions below 4
Date: Mon, 10 Feb 2020 00:39:48 +0000
Message-ID: <79525.c583914906@nixpkgs.nixlore.dev>
In-Reply-To: <79525@nixpkgs.nixlore.dev>
References: <79525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79525#issuecomment-583914906
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when I regenerate the hackage-packages.nix using hackage2nix and then build the package it succeeds

Okay, this sounds good to me.  I'm not sure why this would be happening either.

I'll go ahead and merge this in, but please keep an eye on the `haskell-updates` branch for the next few days.  Next time it gets an update (which generally happens once a day?), please try building `gi-gdkx11`.  If it doesn't build for whatever reason, please open an issue (or a PR if you know how to fix it).
