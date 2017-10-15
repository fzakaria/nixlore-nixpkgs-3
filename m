From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 15 Oct 2017 17:11:44 +0000
Message-ID: <29290.c336726079@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-336726079
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought you also mentioned something to the effect of this laptop possibly having graphics wired in an odd manner, which would explain my shock at learning I have no control over it in the BIOS. 

The [actual specs](https://www.amazon.com/dp/B015ZG997I) refer to the GeForce GTX 960M as a "graphics coprocessor," which makes me wonder if they're just using that term for marketing or if the motherboard is actually designed so it replaces integrated graphics. It seems like possibly the latter, which is kind of horrible.

I'm constantly reminded that reinstalling from scratch is pointless with NixOS, but since I have no idea what upgrade in the 17.03 channel led to this I'm tempted to just boot from a disk image and add in bits of my configuration.nix until I find it. I suppose bisecting it would achieve the same ends, but considering I've tried all combinations of the likely culprits and never even been able to boot into just an xterm I'm suspicious some of the garbage left behind when removing packages could be misleading when troubleshooting.
