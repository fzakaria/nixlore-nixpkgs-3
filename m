From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon not working
Date: Mon, 15 Apr 2019 21:24:37 +0000
Message-ID: <57327.c483424714@nixpkgs.nixlore.dev>
In-Reply-To: <57327@nixpkgs.nixlore.dev>
References: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327#issuecomment-483424714
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah there's no configuration for i3+pantheon.
Someone could do gnome-flashback and i3. but we can't use it without gnome-shell yet #54415

> If it's not expected to work, maybe there should a nix assertion that says so?

I don't think there's anything to assert on. If someone enables pantheon and also i3 windowmanager
they could start either session interchangeably. Wasn't made to intersect.

Though it seems a lot of nixos users want things like https://github.com/NixOS/nixpkgs/blob/2fcb11a2442b27834db87b2f62511037c31b5e36/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix so maybe we should make that generic to make any gnome-session.
