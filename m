From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network Manager vs wpa_supplicant
Date: Wed, 04 Nov 2015 10:23:08 +0000
Message-ID: <10804.c153672952@nixpkgs.nixlore.dev>
In-Reply-To: <10804@nixpkgs.nixlore.dev>
References: <10804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10804#issuecomment-153672952
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried booting recent ubuntu live cd 15.10 to see if there's any difference, almost the same problem. But in its case, it keeps trying to read the interface `p2p-dev-wlp6s0` instead of just `wlp6s0`, no idea why it somehow changes the interface name randomly, then it just fails to do anything because `p2p-dev-wlp6s0` doesn't exist. But of course the GUI and Network Manager's nmcli works.
