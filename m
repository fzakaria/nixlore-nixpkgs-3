From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Mon, 04 May 2015 21:44:50 +0000
Message-ID: <7669.c98856816@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98856816
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than news it seems like a bug somewhere that needs fixing. Do any of
you have an idea as to what is actually breaking in the channel-cache?
On Mon, May 4, 2015 at 17:43 Moritz Ulrich notifications@github.com wrote:

> I can confirm clearing /nix/var/nix/channel-cache works. Can we please
> document this as news and/or in the manual so people on the current channel
> release aren't caught by this?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98856559.
