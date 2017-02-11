From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 11 Feb 2017 16:06:19 +0000
Message-ID: <22637.c279155727@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-279155727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Thanks for working on this!

> This is useful in case you wish to be connected to one or more private
> cjdns networks, and/or also be connected to a public network (e.g.
> Hyperboria).

Another use case is simply to gain more IP addresses on the same
machine.

On the whole I like the change as is, even though it breaks existing
installations.  I think that it is a step in the right direction.
