From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sat, 25 Apr 2020 23:45:15 +0000
Message-ID: <86007.c619455729@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007#issuecomment-619455729
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked the PR to not include kernel 4.19.y from lopsided98, but rather to use the latest tagged release in `ayufan-rock64/linux-kernel` repo - that is `4.4.202-1237-rockchip-ayufan`.

Tested on my RockPro64 and even the PCIe works fine.
