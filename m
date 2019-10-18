From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Fri, 18 Oct 2019 17:30:07 +0000
Message-ID: <71291.c543850219@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-543850219
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aszlig `certbot` uses `pebble` for their integration tests. However, they also seem to require network access - see https://github.com/certbot/certbot/issues/7450.

I think we are talking about replacing the whole boulder dance in the
nixos test with the simpler-to-deploy `pebble`.

I think this is a good idea.

However I'd like first to focus on having the current setup up and
running given the tight timeframe regarding the ACME V2 deployment.

Maybe we should open an issue about this refactoring? WDYT
