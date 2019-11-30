From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: use upstream U-Boot
Date: Sat, 30 Nov 2019 16:32:35 +0000
Message-ID: <74580.c559992062@nixpkgs.nixlore.dev>
In-Reply-To: <74580@nixpkgs.nixlore.dev>
References: <74580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74580#issuecomment-559992062
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting, I noticed that my MAC address changed when I first switched to 2019.10, but it has stayed the same since then. I see the following message in U-Boot:
```
Warning: ethernet@ff540000 (eth0) using random MAC address - 02:9c:c7:32:89:bb
```
but that address does not get used in Linux.
