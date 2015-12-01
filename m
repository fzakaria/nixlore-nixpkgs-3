From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Tue, 01 Dec 2015 11:24:47 +0000
Message-ID: <11276.c160939472@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160939472
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbakke the Debian system in question was on kernel `4.1`, but I will try booting with `libata.force=noncqtrim` instead and see if the problem persists. I hit the issue this morning, so it's happening with some regular frequency.

I'll also try upgrading the firmware but that might not happen until later this evening.

Thanks again!
