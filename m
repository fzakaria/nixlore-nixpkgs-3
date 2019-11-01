From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add dbus dependencies for gnome3 pinentry
Date: Fri, 01 Nov 2019 00:16:45 +0000
Message-ID: <72391.c548618539@nixpkgs.nixlore.dev>
In-Reply-To: <72391@nixpkgs.nixlore.dev>
References: <72391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72391#issuecomment-548618539
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, it is
https://github.com/NixOS/nixpkgs/blob/2f92befaf366545532484bd58799892a0d6d5f5b/nixos/modules/services/desktops/gnome3/gnome-keyring.nix#L36

But should that be promoted to `core-os-services` as well? as someone could disable gnome-keyring but still need gcr dbus services.
