From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polybar: init
Date: Wed, 04 Mar 2020 12:42:43 +0000
Message-ID: <81510.c594498102@nixpkgs.nixlore.dev>
In-Reply-To: <81510@nixpkgs.nixlore.dev>
References: <81510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81510#issuecomment-594498102
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, this looks too trivial for a module to include in nixpkgs. It doesn't do anything except add a font to the system fonts. Is that even necessary in all cases? If I use another font for my polybar, I won't need the siji font, will I? Of course you need the fonts that you use in configs.
