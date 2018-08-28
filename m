From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: 1.8.2 -> 2018-04-10
Date: Tue, 28 Aug 2018 13:36:49 +0000
Message-ID: <45276.c416586662@nixpkgs.nixlore.dev>
In-Reply-To: <45276@nixpkgs.nixlore.dev>
References: <45276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45276#issuecomment-416586662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not look into ninja very much (meson has mostly hide it from me) but, if possible, I would prefer `fetchpatch`ing the PR, there might be many changes for the last year and the risk of breakage would be probably greater. We should probably also let ofborg or hydra build at least some of the packages that depend on ninja to be more certain there were no regressions. Otherwise, I also prefer a single package.
