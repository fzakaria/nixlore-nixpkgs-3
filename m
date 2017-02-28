From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Tue, 28 Feb 2017 19:42:53 +0000
Message-ID: <22637.c283141714@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-283141714
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman thanks for the routing suggestions, I'll try it when I get
time.

>  So the question is, would it make sense to preserve backward
>  compatibility for the two different use-cases?
>
> What do you mean by preserving backwards compatibility?

By that I mean "not to force people to change their configuration.nix".
E.g. @ehmry did not like that but he is not using it anyway.  Other
people might complain though when their config breaks.  I am personally
fine with it.
