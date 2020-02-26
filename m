From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wantedBy not working when used from upstream systemd units
Date: Wed, 26 Feb 2020 18:51:53 +0000
Message-ID: <81138.c591583344@nixpkgs.nixlore.dev>
In-Reply-To: <81138@nixpkgs.nixlore.dev>
References: <81138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81138#issuecomment-591583344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly, we had to do `wants` manually in gnome-settings-daemon https://github.com/NixOS/nixpkgs/blob/954d44f875c20069478c05b1c81c11da7669944e/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix#L50. But everything has the links in the package.
