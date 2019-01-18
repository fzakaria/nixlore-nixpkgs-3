From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Fri, 18 Jan 2019 03:27:41 +0000
Message-ID: <53170.c455415606@nixpkgs.nixlore.dev>
In-Reply-To: <53170@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#issuecomment-455415606
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to get mainline 4.20 to boot on the RockPro64, but I didn't try that hard. I was able to get mainline to boot on the Rock64 a while ago but had lots of problems with ethernet and USB. Currently, I use a [custom version of ayufan's `linux-mainline-kernel` rebased against the latest mainline stable branch](https://github.com/lopsided98/linux/tree/rock64-4.20.y). ayufan's [`linux-mainline-kernel`](https://github.com/ayufan-rock64/linux-mainline-kernel) or [`linux-kernel`](https://github.com/ayufan-rock64/linux-kernel) should both work fine, except I wasn't able to get the latter to compile last time I tried.
