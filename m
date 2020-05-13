From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Concerning warning log related to networking.interfaces.<name?>.tempAddress
Date: Wed, 13 May 2020 05:16:25 +0000
Message-ID: <86764.c627751217@nixpkgs.nixlore.dev>
In-Reply-To: <86764@nixpkgs.nixlore.dev>
References: <86764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86764#issuecomment-627751217
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may seem related but it is not a duplicate.

First the concerning logs are warning (PRIORITY=4) which makes me less inclined to whitelist it in journalwatch.

Also, there are no interfaces named `eth0` and `eth1`. It seems [Predictable Network Interface Names](https://www.freedesktop.org/wiki/Software/systemd/PredictableNetworkInterfaceNames/) is not respected.
