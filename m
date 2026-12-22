From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Tue, 22 Dec 2026 01:05:22 +0000
Message-ID: <359366.c7932522087@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-7932522087
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222010522.ChBdofTorCmmh_7P-VPNcxW3aSF4WYga_bGlGwn9JO8@z>

I mean, we could just model an IPFS fetcher based on the bittorrent fetcher and use kubo directly which would be appreciably faster.

https://github.com/NixOS/nixpkgs/blob/524a3ffb0e132d7b2761306a053e4f6862303312/pkgs/build-support/fetchtorrent/default.nix#L145-L174
