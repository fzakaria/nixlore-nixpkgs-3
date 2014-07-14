From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Mon, 14 Jul 2014 03:47:40 +0000
Message-ID: <3232.c48863161@nixpkgs.nixlore.dev>
In-Reply-To: <3232@nixpkgs.nixlore.dev>
References: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232#issuecomment-48863161
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti The `hdevtools` weirdness that I had been seeing -- it referring to the old 7.6.3 package cache -- was due to out-dated `.hdevtools.sock` files laying around.
