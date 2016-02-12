From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 17:17:35 +0000
Message-ID: <12927.c183418486@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183418486
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this got a bit off-topic here, I've opened #12957 to continue the discussion over there.

On-topic: :+1: I'm in favor of this, but as to @peti's comment, let's rate limit using `sysctl` instead of adding another netfilter module.
