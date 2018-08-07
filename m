From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet: not working in taffybar
Date: Tue, 07 Aug 2018 19:13:53 +0000
Message-ID: <43836.c411169541@nixpkgs.nixlore.dev>
In-Reply-To: <43836@nixpkgs.nixlore.dev>
References: <43836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43836#issuecomment-411169541
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option enables a bunch of services here:

https://github.com/nixos/nixpkgs/blob/ec1082c58fec2f0739855d4dc01df6fdd335e0a3/nixos/modules/services/x11/desktop-managers/gnome3.nix#L92

That's probably a good place to start if you want to avoid enabling all of gnome.
