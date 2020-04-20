From: "fxkrait" <fxkrait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evince 'Save Current Settings as Default' does not work.
Date: Mon, 20 Apr 2020 05:03:22 +0000
Message-ID: <85593.c616310717@nixpkgs.nixlore.dev>
In-Reply-To: <85593@nixpkgs.nixlore.dev>
References: <85593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85593#issuecomment-616310717
X-GitHub-Login: fxkrait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have read the wiki on Gnome applications.

https://nixos.wiki/wiki/GNOME

Add this to your nix config `programs.dconf.enable = true;` issued solved.
