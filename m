From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Thu, 16 Jun 2016 00:10:10 +0000
Message-ID: <16230.c226355594@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-226355594
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, FWIW, if I restart the machine, the bridge is present as intended.

So something in the systemd logic seems to not be firing as a result of the `nixos-rebuild switch`, even though the final configuration works from a reboot...

I'm far too much of a NixOS noob to know if #15815 is a similar failure or not!  :)
