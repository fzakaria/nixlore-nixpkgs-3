From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolved: use resolved's static resolv.conf
Date: Sat, 08 Jul 2017 18:39:30 +0000
Message-ID: <27144.c313873809@nixpkgs.nixlore.dev>
In-Reply-To: <27144@nixpkgs.nixlore.dev>
References: <27144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27144#issuecomment-313873809
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@florianjacob Thanks.

It's unfortunate that @Mic92 has several concerns, which might be legitimate. I suppose you could write some tests for the setups described by @Mic92 and then show that it still works. AFAIK, these tests run before a release.

Alternatively, @Mic92 could give a specific set of requirements to get this in.

If @Mic92 can't give more specific requirements, try the mailinglist. 

If the properties on which the networking configurations described by @Mic92 do not follow from NixOS  documentation, I am in favor of breaking them, because this provides incentives for stakeholders to write documentation and tests.
