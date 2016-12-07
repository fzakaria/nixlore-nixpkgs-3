From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vte and vte-ng collision
Date: Wed, 07 Dec 2016 20:37:41 +0000
Message-ID: <20979.c265566118@nixpkgs.nixlore.dev>
In-Reply-To: <20979@nixpkgs.nixlore.dev>
References: <20979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20979#issuecomment-265566118
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That command probably wouldn't do what you expect. Most likely you want to set `services.xserver.desktopManager.gnome3.enable = true;` in your `configuration.nix`.
