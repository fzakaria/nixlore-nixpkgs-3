From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 23:30:08 +0000
Message-ID: <78011.c576059857@nixpkgs.nixlore.dev>
In-Reply-To: <78011@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#issuecomment-576059857
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. I figured it out from your other review. I assume that the disablement should propogate too? IE: if aiohttp is disabled in py27, then anything that uses it should also be explicitly disabled? That's what I did here for the two that use aiohttp.

Thanks! Hopefully its good to go.
