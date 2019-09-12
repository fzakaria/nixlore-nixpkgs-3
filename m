From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: Add libsnark to stop build failures
Date: Thu, 12 Sep 2019 21:31:44 +0000
Message-ID: <68535.c531014905@nixpkgs.nixlore.dev>
In-Reply-To: <68535@nixpkgs.nixlore.dev>
References: <68535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68535#issuecomment-531014905
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great question @rht and I ought to have included it in the original report.

The failure can be seen on https://hydra.nixos.org/build/100607516/nixlog/2 in the `staging-19.09` build 100607516 of evaluation [1541899](https://hydra.nixos.org/eval/1541899?full=1#tabs-still-fail).

I've not yet had a chance to follow up on other evaluations.
