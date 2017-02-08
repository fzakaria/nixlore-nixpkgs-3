From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Wed, 08 Feb 2017 12:50:46 +0000
Message-ID: <22503.c278320657@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-278320657
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar A fix has been merged in systemd and would be available in systemd v233. 

I then added a FIXME comment in our systemd module that says we could remove rights when we use systemd v233.
