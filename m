From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix dhcpcd when mac address set
Date: Sun, 17 May 2020 19:23:16 +0000
Message-ID: <87116.c629847365@nixpkgs.nixlore.dev>
In-Reply-To: <87116@nixpkgs.nixlore.dev>
References: <87116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87116#issuecomment-629847365
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm - the systemd.link files should trigger every time a new device appears, and not just on a specific point in time - so it should be way more robust.

I'll send a PR shortly that will make use of this for scripted networking as well, feedback appreciated.
