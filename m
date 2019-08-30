From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Fri, 30 Aug 2019 15:38:22 +0000
Message-ID: <67768.c526648341@nixpkgs.nixlore.dev>
In-Reply-To: <67768@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#issuecomment-526648341
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you propose we do instead?

I'm not sure what the correct approach is, but what's currently proposed in this PR is counter-intuitive.
At the _very least_ the Redis module should contain a note stating that this is a side-effect of enabling the module though I think that this is also not enough.
