From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Sun, 17 Nov 2019 12:00:10 +0000
Message-ID: <73504.c554738601@nixpkgs.nixlore.dev>
In-Reply-To: <73504@nixpkgs.nixlore.dev>
References: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504#issuecomment-554738601
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an upstream bug - I asked in https://github.com/systemd/systemd/pull/14010#issuecomment-554738488 for a backport to `systemd-stable` (which our systemd derivation bases on), otherwise, we could manually apply the patch there, too.
