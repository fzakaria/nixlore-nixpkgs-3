From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: patch releases for 0.23, 0.28, 0.34, 0.36 and 0.38
Date: Mon, 18 Dec 2017 14:05:55 +0000
Message-ID: <32795.c352434519@nixpkgs.nixlore.dev>
In-Reply-To: <32795@nixpkgs.nixlore.dev>
References: <32795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32795#issuecomment-352434519
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are you re-adding 0.36 when that one is not used anywhere?

It's a version maintained by upstream, the marginal cost of adding it in is negligible and it lowers the barriers of entry for whoever might need it.

I can fully understand if "there are no users, so it doesn't belong here" overrules it, but from my point of view, I think it makes sense to apply the "whatever makes it easier for people to use nixos/nixpkgs".
