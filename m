From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krohnkite: init at 0.5
Date: Wed, 27 Nov 2019 18:33:53 +0000
Message-ID: <74262.c559204969@nixpkgs.nixlore.dev>
In-Reply-To: <74262@nixpkgs.nixlore.dev>
References: <74262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74262#issuecomment-559204969
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm just realized nix-shell didn't call the install phase, now it should install at least.

But there is still an issue I can't understand though.. I copied the "solution" from other kwin script in the tree (only example), but plugin still complains about `Plugin does not provide configuration file in expected location`. When I manually check it's there..

Maybe installing over home-manager puts some wrong library paths..
