From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds support xen domU lightweight containers
Date: Tue, 16 Jan 2018 13:47:54 +0000
Message-ID: <33922.c357965340@nixpkgs.nixlore.dev>
In-Reply-To: <33922@nixpkgs.nixlore.dev>
References: <33922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33922#issuecomment-357965340
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> btw. we also have a section in our wiki on how to install nixos on different providers: https://nixos.wiki/wiki/NixOS_friendly_hosters

Right. domainfactory is not listed. And I'm not sure I would advise to use domainfactory with nixOS right now. With the missing PV Kernel support, and their only active Xen and PV kernel offerings for their JiffyBox's it's more of a challenge to get NixOS working.

I just happen to have a JiffyBox already, otherwise I would likely have chosen digital ocean or similar.

That is not to say, that the PV Kernel support make exclusive sense for domainfactory only. It's basically what any hoster running xen without a bootloader would require.
