From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 09:06:17 +0000
Message-ID: <967.c24496952@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24496952
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that bothers me is that this patch introduces usage of the non-standard `versionedDerivation` mechanism into this expression for no apparent reason. Also, it seems to me like this test is not Nix-specific, so I would prefer it to be incorporated into `bup`'s test suite upstream, rather to to apply this very complicated code to Nixpkgs.
