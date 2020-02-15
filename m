From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Sat, 15 Feb 2020 16:46:06 +0000
Message-ID: <79793.c586618561@nixpkgs.nixlore.dev>
In-Reply-To: <79793@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#issuecomment-586618561
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My testing was done by applying https://github.com/NixOS/nixpkgs/pull/79793/commits/7e7bbcbc29bc689c58a8430da3529ad5c70fa0d0 on top of ac241fb7a570d6cf81d229ad22a8889602639160 (the latest commit that Hydra had finished building bootstrap tools for at the time I started testing) in order to build the bootstrap tools.

I was planning to split 7e7bbcbc29bc689c58a8430da3529ad5c70fa0d0 into its own PR and then let Hydra build a new version of the bootstrap tools. Based on your error, it looks like now some other change has broken the bootstrap tools again.
