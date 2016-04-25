From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to specify interface for defaultGateway6
Date: Mon, 25 Apr 2016 11:24:16 +0000
Message-ID: <12500.c214272376@nixpkgs.nixlore.dev>
In-Reply-To: <12500@nixpkgs.nixlore.dev>
References: <12500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12500#issuecomment-214272376
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a general `network.routes` option providing most of `ip route` options would be appropriate. I needed this a few times already and settled with `networking.localCommands` hacks.

And while we're at it, `networking.rules` for policy routing and support for multiple routing tables would be cool, too. ;)
