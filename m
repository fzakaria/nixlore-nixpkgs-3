From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsd service: init
Date: Fri, 12 Feb 2016 13:08:28 +0000
Message-ID: <12932.c183319757@nixpkgs.nixlore.dev>
In-Reply-To: <12932@nixpkgs.nixlore.dev>
References: <12932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12932#issuecomment-183319757
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we expose the `server_ip` option of the global directory of `pdnsd.conf`, then we can fill it in `network.nameservers`. That sounds like a sensible thing to do.
