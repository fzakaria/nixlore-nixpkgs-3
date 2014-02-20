From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade Systemd to v209
Date: Thu, 20 Feb 2014 11:58:50 +0000
Message-ID: <1795.c35614017@nixpkgs.nixlore.dev>
In-Reply-To: <1795@nixpkgs.nixlore.dev>
References: <1795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1795#issuecomment-35614017
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we want systemd-networkd. It really seems bloat to me that systemd is now doing things like DHCP, when we have packages like dhcpcd that work just fine (and probably have more features and fewer bugs).
