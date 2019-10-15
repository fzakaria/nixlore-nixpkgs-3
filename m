From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 15 Oct 2019 15:32:32 +0000
Message-ID: <66978.c542272215@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-542272215
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It means you have to explicitly set for which network interfaces you want DHCP if networkd is denabled. I think this is a thing we can fix after merging to be honest, as it's only a problem for now if networkd is enabled. Lets file a new issue for it. I'm pretty familiar with the networkd changes and can probably create a PR for it.  but it's not worth blocking what we already have.
