From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Sun, 20 Dec 2026 17:25:29 +0000
Message-ID: <359366.c7891176579@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-7891176579
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we used i.e. IPFS, we could even make content accessible via HTTPS via a public gateway.

Currently suffering through a very slow 160MB download from the IA (probably due to significant stress from abusive scrapers) and this thought just re-occurred to me.

It wouldn't even require any hairy additions to fetchurl and friends as it'd just be HTTPS from our PoV. We should probably just try this.
