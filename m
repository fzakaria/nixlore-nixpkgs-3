From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Fri, 17 Sep 2021 13:57:59 +0000
Message-ID: <81172.c921818600@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-921818600
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd personally like to see us stabilizing systemd v249 before also merging this.
> 
> Nftables support in systemd was some releases ago and tested in Debian/Fedora, what do you expect to change in this PR when systemd is stabilized? And what does stabilizing mean?

I'm 100% sure that merging this will break things. Better not to have two breaking changes at the same time.
