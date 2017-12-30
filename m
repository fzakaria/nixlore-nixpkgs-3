From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaPackages: match version of magit-popup to magit
Date: Sat, 30 Dec 2017 15:25:54 +0000
Message-ID: <33191.c354551713@nixpkgs.nixlore.dev>
In-Reply-To: <33191@nixpkgs.nixlore.dev>
References: <33191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33191#issuecomment-354551713
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've accepted this because `melpaPackages` already has similar overrides in a few other places:

https://github.com/NixOS/nixpkgs/blob/f0f290e6cb6f58d4fdfefb740505e0b928b443cc/pkgs/applications/editors/emacs-modes/melpa-packages.nix#L46

https://github.com/NixOS/nixpkgs/blob/f0f290e6cb6f58d4fdfefb740505e0b928b443cc/pkgs/applications/editors/emacs-modes/melpa-packages.nix#L69

https://github.com/NixOS/nixpkgs/blob/f0f290e6cb6f58d4fdfefb740505e0b928b443cc/pkgs/applications/editors/emacs-modes/melpa-packages.nix#L82
