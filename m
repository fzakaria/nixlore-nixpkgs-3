From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] haskell: Fix developPackage ignoring extend
Date: Mon, 25 May 2020 01:01:39 +0000
Message-ID: <88841.c633329056@nixpkgs.nixlore.dev>
In-Reply-To: <88841@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841#issuecomment-633329056
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aver1y Thanks for trying to fix this up.

Two things:

- Do you have a short reproducible example of how `developPackage` fails without this change? (And how it is fixed with this change?)
- Could you send this PR to the `haskell-updates` branch (instead of `master`).

-------------------

cc @peti, @Ericson2314, and @matthewbauer to get some more eyeballs on this.
