From: "paigeadelethompson" <paigeadelethompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: iif/oif startup problems
Date: Fri, 26 May 2023 21:55:32 +0000
Message-ID: <71227.c1564999478@nixpkgs.nixlore.dev>
In-Reply-To: <71227@nixpkgs.nixlore.dev>
References: <71227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71227#issuecomment-1564999478
X-GitHub-Login: paigeadelethompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also my understanding is that if expense ever does become a deal killer for nftables, they have something called flowtables in nftables which helps you offload with cards that support fastpath though it may not be the solution you're looking for depending on what your needs are.
