From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.1 -> 1.2
Date: Sat, 03 Mar 2018 18:12:12 +0000
Message-ID: <36251.c370167978@nixpkgs.nixlore.dev>
In-Reply-To: <36251@nixpkgs.nixlore.dev>
References: <36251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36251#issuecomment-370167978
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/33198#issuecomment-366558419 :(

What I remember of the details:

* desktop file is broken-- submitted issue and upstream fixed it (trivial capitalization problem)
* top bar is too small / cuts off text within

IIRC it also died on some inputs that worked previously, but I can't find them currently.

Upstream seems to have fixed both of these, but also requires using a newer radare2.

Tried git version ~2 weeks ago, here's that branch: https://github.com/dtzWill/nixpkgs/tree/feature/r2-cutter-1.2-git .

Will update to latest git shortly and see how that goes...

* Updating and rebasing branch, so here's the reference to the commit mentioned above: https://github.com/dtzWill/nixpkgs/commit/aa951bec45a85d1758e7396e2c4e796c44d6cb86
* It requires git versions of a few things, not sure this should be default.

Hopefully they cut a new release soon? :) They (and radare2) move pretty fast, past 3 releases were ~1 mo apart and last was in January.

Don't feel strongly about what to do here, my inclination is to keep things simple and just move to update when it is available.
