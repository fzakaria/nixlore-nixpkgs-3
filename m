From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: rename from gdk_pixbuf
Date: Sat, 27 Jul 2019 09:14:14 +0000
Message-ID: <61876.c515669364@nixpkgs.nixlore.dev>
In-Reply-To: <61876@nixpkgs.nixlore.dev>
References: <61876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61876#issuecomment-515669364
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't/shouldn't manually change anything in `haskell-packages.nix`.
https://github.com/NixOS/cabal2nix/pull/424 was merged so it can be regenerated using the new name, but this change had to happen before that. If I were to just manually change it without that it would have regenerated using the old name.

Since I have no control over the haskell infustructure in nixpkgs and know very little of it, I'm expecting @peti to correct this and why I expected this to happen. I'm waiting for it to be corrected because it's out of my control.
