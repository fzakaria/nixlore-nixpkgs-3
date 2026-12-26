From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leancrypto: fix cross compilation
Date: Sat, 26 Dec 2026 17:21:14 +0000
Message-ID: <607043.c8098851988@nixpkgs.nixlore.dev>
In-Reply-To: <607043@nixpkgs.nixlore.dev>
References: <607043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607043#issuecomment-8098851988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226172114.uBDTKaMa8Wol8mhrvc_f6UbYiIPsBL7vilp4N1yUPzo@z>

> With some conditioning we could avoid non-cross rebuilds and fix it on master already (relatively easily, I think). But I'm not sure how much people care about this.

I care about this fix :). Thou I wouldn't have minded at all if this was not conditioned, since for cross compiling a full system, it doesn't matter if a PR merged to a local branch is on `staging` or `master`.
