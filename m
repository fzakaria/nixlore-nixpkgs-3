From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable official branding
Date: Wed, 31 Jan 2018 20:05:16 +0000
Message-ID: <34463.c362054145@nixpkgs.nixlore.dev>
In-Reply-To: <34463@nixpkgs.nixlore.dev>
References: <34463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34463#issuecomment-362054145
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir thank you for starting the work on this.

I think better option would be to set ``enableOfficialBranding`` to ``true`` ([here](https://github.com/andir/nixpkgs/blob/6d4022c624c1a11f87cb20fa6c6fa3ade5fdd8b4/pkgs/applications/networking/browsers/firefox/common.nix#L46). Then everything using ``common.nix`` would be branded officially (firefox, firefox-esr, ...)
