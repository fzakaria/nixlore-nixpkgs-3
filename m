From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add support for the Raspberry Pi Zero W
Date: Sun, 27 May 2018 00:33:55 +0000
Message-ID: <41091.c392296791@nixpkgs.nixlore.dev>
In-Reply-To: <41091@nixpkgs.nixlore.dev>
References: <41091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41091#issuecomment-392296791
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, those commits look great. I agree that we should probably switch to using a mainline kernel whenever we can. I am running mainline on my Raspberry Pi 1B and Zero W, and it is working well. The only issue I ran into was that the wifi didn't work out of the box on the Zero W, but I have a fix for that (I think it will also fix the Raspberry Pi 3's wifi).

I tried updating `linux_rpi` to the latest version a few days ago, but I wasn't able to get it to boot. I didn't update `raspberrypifw`, so maybe that was the problem.
