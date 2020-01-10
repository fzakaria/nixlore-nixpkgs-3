From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: prevent systemd from changing MAC address
Date: Fri, 10 Jan 2020 12:02:52 +0000
Message-ID: <77405.r341120702@nixpkgs.nixlore.dev>
In-Reply-To: <77405@nixpkgs.nixlore.dev>
References: <77405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77405#pullrequestreview-341120702
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've had similar issue, outgoing ping requests was failing with ```Destination unreachable: Address unreachable``` and several restarts after boot was needed to make zerotier work and this problem seem to go away with this fix.

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
