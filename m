From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing WiFi driver while installing NixOS 16.03 on my Mac Mini 7,1
Date: Sun, 08 Jul 2018 23:08:24 +0000
Message-ID: <15162.c403324503@nixpkgs.nixlore.dev>
In-Reply-To: <15162@nixpkgs.nixlore.dev>
References: <15162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15162#issuecomment-403324503
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to the last comment, I've tried 18.03 graphical install ISO and no luck (no module wl found, checked files manually in kernel modules too), the image linked in this pr helped.

Or do you mean it was on the nix store in the image? (I'm new to nixos so didn't check that.. Learning curve :) )

On a side note - had some fun with wpa supplicant and DHCP  :) I'd suggest to document running wpa supplicant in foreground as then it reports errors on screen.. Also how to install DHCP (nix-env -i) and to run dhclient.. 

Anyways, its installed now, lessons learned. So far I like what I see, very much so!
