From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeDesktopItem: add desktop file validation
Date: Sat, 29 Feb 2020 19:27:22 +0000
Message-ID: <75729.c592985528@nixpkgs.nixlore.dev>
In-Reply-To: <75729@nixpkgs.nixlore.dev>
References: <75729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75729#issuecomment-592985528
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this issue as a TODO, i notice we need a unified method to make the icon directories, lot use 
such thing, an integrated helper would be welcome  :
https://github.com/NixOS/nixpkgs/blob/de0af4a171280f085c6181b7477cefb46cc1ae83/pkgs/applications/networking/p2p/soulseekqt/default.nix#L56-L59

Edit: i forget to say i search for tools to do it well/better, i don't find any, but  xdg-desktop-icon was very useless and make nothing interesting imho.
