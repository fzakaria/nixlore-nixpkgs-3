From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 10 Jun 2016 12:30:56 +0000
Message-ID: <16107.c225169483@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-225169483
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I'll need to check. I'm mostly using it in a virtualized environment and assumed I needed the Xen guest stuff turned on, but that might only be necessary for paravirtualization (that would make sense to me at least). I haven't really done much testing and am about to go on vacation for two weeks, so I guess I'll figure out if anything breaks when I get back 😄 

Either way, thanks for putting so much effort into this. I'm hoping we can get more people on a nice hardened-by-default system and then there will be more people to help maintain improvements!
