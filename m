From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Sat, 28 Dec 2019 17:41:22 +0000
Message-ID: <69360.c569437137@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-569437137
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "fix" for now is hardcoding the MAC address of the bridge to as it has been before the systemd bump.

I think it's more a problem with the Packet networking environment than wrong behaviour of NixOS / systemd, and with more and more distributions switching to a later systemd version, something not limited to NixOS at all.

It'd be good to get some feedback from Packet about how they intend to address this.
