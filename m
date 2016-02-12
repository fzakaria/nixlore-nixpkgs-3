From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsd service: init
Date: Fri, 12 Feb 2016 13:23:07 +0000
Message-ID: <12932.c183326405@nixpkgs.nixlore.dev>
In-Reply-To: <12932@nixpkgs.nixlore.dev>
References: <12932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12932#issuecomment-183326405
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I was confused. What a user put into `network.nameservers` depends on one's network stack. It could be `127.0.0.1` for IPv4 or `::1` for IPv6.
