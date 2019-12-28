From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Sat, 28 Dec 2019 18:48:42 +0000
Message-ID: <69360.c569442011@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-569442011
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grahamc/packet-nixos lists as "The Official NixOS install images for Packet.net", so I assume their images are built with this configuration.

However, even if they are built that way, having to carry  around packet-specific networking quirks is unfortunate - I hope the underlying problems get fixed.

People configuring their bridges with a recent enough networkd on other distros will run into the same problems.
