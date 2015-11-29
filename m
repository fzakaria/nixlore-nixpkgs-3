From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sun, 29 Nov 2015 03:04:10 +0000
Message-ID: <2079.c160362604@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-160362604
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would keep me on DO, instead of forcing me onto Linode or some other providers. One key issue with that, however, is that DO makes some assumptions about how the filesystem is laid out. [I made an issue](https://github.com/gh2o/digitalocean-debian-to-arch/issues/7) on [digitalocean-debian-to-arch](https://github.com/gh2o/digitalocean-debian-to-arch) about this, which was ultimately worked out.

Either way, if other NixOS folks are trying this on DO, this will almost certainly become an issue.
