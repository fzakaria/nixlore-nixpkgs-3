From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: set `networking.firewall.allowedUDPPorts` automatically
Date: Wed, 24 Apr 2019 07:59:18 +0000
Message-ID: <60124.c486113160@nixpkgs.nixlore.dev>
In-Reply-To: <60124@nixpkgs.nixlore.dev>
References: <60124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60124#issuecomment-486113160
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We typically don't want to do this, with the notable exception of openssh. This is because it is easy for users to add this configuration setting, but difficult for users to remove it. I would personally prefer we not do this, even though I do understand that it makes common case configuration easier.

Alright, yea that makes sense.

I couldn't find any issues/ PRs where this rationale had been pointed out explicitly before. So I guess this is now documentation :sweat_smile:
