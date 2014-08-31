From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cjdns declarative configuration
Date: Sun, 31 Aug 2014 22:17:25 +0000
Message-ID: <3241.c54003164@nixpkgs.nixlore.dev>
In-Reply-To: <3241@nixpkgs.nixlore.dev>
References: <3241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3241#issuecomment-54003164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the systemd unit want network.target when it should have wanted network-interfaces.target (like OpenVPN), because of that CJDNS would not connect to peers reliably and that is now fixed.

I've also updated the package, which was almost 6 months out of date.
