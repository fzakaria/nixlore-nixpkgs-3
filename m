From: "hiibolt" <hiibolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to debug "waiting for device to appear".
Date: Sun, 13 Oct 2024 22:41:06 +0000
Message-ID: <24584.c2409233972@nixpkgs.nixlore.dev>
In-Reply-To: <24584@nixpkgs.nixlore.dev>
References: <24584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24584#issuecomment-2409233972
X-GitHub-Login: hiibolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jdbosser sorry haha, my eldest was a month old when I closed the issue so in my lack of sleep zombie state I didn't elaborate (I don't have access to the liamwigney account anymore but this was my alt).
> 
> My issue was really simple, after install I was changing from APCI back to RAID in the BIOS. But I needed to just leave the disk setting as APCI to book NixOS.
> 
> The problem was that I was dual booting and windows was installed with RAID enabled so I had to manually swap between settings in the BIOS depending on which OS I was trying to use.
> 
> So the issue was literally RAID mode didn't/doesn't work like my admittedly short comment says. These days I only run NixOS so I just keep it in APCI mode!
> 
> Hopefully this helps if you've got the same issue

I’d like to give my utmost thanks for coming back to share your solution, you saved me and likely others a ton of time!
