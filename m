From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: make the standard nixos grub background default
Date: Sun, 31 Jul 2016 15:58:53 +0000
Message-ID: <17405.c236438074@nixpkgs.nixlore.dev>
In-Reply-To: <17405@nixpkgs.nixlore.dev>
References: <17405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17405#issuecomment-236438074
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually like the Plasma artwork! But, I have no problem making the default adhere to the NixOS artwork better. My one request is to add a NixOS configuration option to use the stock artwork (if for no other reason than testing) like `services.xserver.desktopManager.kde5.stockArtwork` which would default to `false`, but disable the modifications if `true`.

As far as consistency, there _is_ a Plasma GRUB theme, but I haven't figured out how to apply it yet!
