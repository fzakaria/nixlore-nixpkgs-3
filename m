From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue fails to start "Failed to load configuration file 'etc/geoclue/geoclue.conf'"
Date: Wed, 19 Dec 2018 21:00:43 +0000
Message-ID: <52512.c448742257@nixpkgs.nixlore.dev>
In-Reply-To: <52512@nixpkgs.nixlore.dev>
References: <52512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52512#issuecomment-448742257
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This suffers the same issue fwupd did: only the bundled config is used, not the one created by NixOS module.

The [NixOS module](https://github.com/NixOS/nixpkgs/blob/65dfc2b272819760f7c7adf848ccff36390c0425/nixos/modules/services/desktops/geoclue2.nix#L43) doesn't create a config file yet, so that change should be fine.
