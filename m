From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Tue, 20 Oct 2020 06:34:39 +0000
Message-ID: <66601.c712627479@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-712627479
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hard work on this feature. I’m looking forward to reverse PRIME!

I’ve updated [the wiki page](https://nixos.wiki/index.php?title=Nvidia&oldid=4890#sync_mode) to clarify that [just like offload mode](https://nixos.wiki/index.php?title=Nvidia&oldid=4890#offload_mode), only some laptops need modesetting to be added to videoDrivers. For example, doing so on my X1 Extreme (20QV) breaks external monitors and glxinfo, makes picom segfault, and makes firefox and chrome flicker every few seconds.
