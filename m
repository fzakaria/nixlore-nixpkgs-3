From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Tue, 23 Aug 2016 19:15:00 +0000
Message-ID: <17670.c241845028@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#issuecomment-241845028
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like cargo supports [implicit local package overrides via magic paths](http://doc.crates.io/specifying-dependencies.html#overriding-with-local-dependencies). Could you leverage that to override the Github dependencies? Not familiar with Nix script yet, so I don't actually know what's possible.
