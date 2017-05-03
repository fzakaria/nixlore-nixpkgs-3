From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] broadcom-bt-firmware: init at 12.0.1.1011
Date: Wed, 03 May 2017 21:03:53 +0000
Message-ID: <25478.c299034865@nixpkgs.nixlore.dev>
In-Reply-To: <25478@nixpkgs.nixlore.dev>
References: <25478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25478#issuecomment-299034865
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It should just do nothing for `4.4`. As I understand it, the naming convention that comes out of `bt-fw-converter` is used by kernels < `4.2`. `BCM.hcd` is used by `4.2`-`4.7` (The only kernel NixOS has in this range is `4.4`) and the format that the symlinks use is for kernels > `4.7`.
