From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Sat, 18 Mar 2023 19:39:00 +0000
Message-ID: <80984.c1474968475@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-1474968475
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I've opened a PR with an equivalent of the `nftablesCompat` hack. https://github.com/NixOS/nixpkgs/pull/221831

It is not ideal, but making iptables-nft <-> miniupnpd nftables backend compatible looks non-trivial as well.

This PR is a great improvement to the tests, so I hope this can be merged after my PR!
