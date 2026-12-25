From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Fri, 25 Dec 2026 01:11:33 +0000
Message-ID: <359366.c8051796783@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-8051796783
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225011133.xoXRLgGf-ZeB9RkdCgSEEBqrijm_OcrIUTNC_Pu-Oj4@z>

As long as kubo is configured not to advertise the DHT protocol (`Routing.Type=autoclient` or `dhtclient`), it won't create any routing table churn. Such clients can still query the DHT and establish p2p connections though.

https://github.com/ipfs/kubo/blob/8d5e17c3c12149831a3936ea711a51f54f3afead/docs/config.md?plain=1#L3022-L3056
