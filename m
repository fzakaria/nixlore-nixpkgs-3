From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim: Configurable.nix fails with 'gdk/gdkx.h' file not found
Date: Mon, 10 Dec 2018 17:11:03 +0000
Message-ID: <47452.c445894141@nixpkgs.nixlore.dev>
In-Reply-To: <47452@nixpkgs.nixlore.dev>
References: <47452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47452#issuecomment-445894141
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this only seems to affect the configurable vim, not the regular one? That would suggest that there's a simple compatibility fix that someone made to the main derivation that wasn't applied to configurable.

I can't look at it right now but anyone in @NixOS/darwin-maintainers know what's up with this header?
