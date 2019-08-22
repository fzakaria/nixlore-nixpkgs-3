From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.geojson: 2.4.1 -> 2.5.0
Date: Thu, 22 Aug 2019 13:10:26 +0000
Message-ID: <67064.c523899096@nixpkgs.nixlore.dev>
In-Reply-To: <67064@nixpkgs.nixlore.dev>
References: <67064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67064#issuecomment-523899096
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything OK for me, built locally.

Only one dependent package fails to build: `python27Packages.pyowm`, but this is independent from this PR (fix pending in #67249).

Thanks @geistesk for the review.
