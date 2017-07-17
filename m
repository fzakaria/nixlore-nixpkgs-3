From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Mon, 17 Jul 2017 14:49:38 +0000
Message-ID: <27093.c315778246@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-315778246
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved. http://marc.info/?l=netfilter-devel&m=150027256708621&w=2

> You are probably lacking the reply NAT chain, which needs to be registered.
> https://wiki.nftables.org/wiki-nftables/index.php/Performing_Network_Address_Translation_(NAT)
> I'm updating right now the wiki to put this in bold.
