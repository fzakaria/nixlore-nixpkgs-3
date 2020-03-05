From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/polybar: init
Date: Thu, 05 Mar 2020 18:20:32 +0000
Message-ID: <81510.c595374602@nixpkgs.nixlore.dev>
In-Reply-To: <81510@nixpkgs.nixlore.dev>
References: <81510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81510#issuecomment-595374602
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, this looks too trivial for a module to include in nixpkgs. It doesn't do anything except add a font to the system fonts. Is that even necessary in all cases? If I use another font for my polybar, I won't need the siji font, will I? Of course you need the fonts that you use in configs.

I simple solution could be to just add documentation for using the polybar package. I believe there's a section for that in the nixpkgs manual.
