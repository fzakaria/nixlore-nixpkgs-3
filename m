From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Sun, 17 Nov 2019 12:07:17 +0000
Message-ID: <73504.c554739182@nixpkgs.nixlore.dev>
In-Reply-To: <73504@nixpkgs.nixlore.dev>
References: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504#issuecomment-554739182
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is an upstream bug - I asked in systemd/systemd#14010 (comment) for a backport to systemd-stable (which our systemd derivation bases on)

Great. I wasn't aware systemd provided a stable track. I'm happy to wait a day or two, to see if upstream backport the fix.
