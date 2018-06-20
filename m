From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 on Wayland sets `SSH_AUTH_SOCK` which breaks stuff
Date: Wed, 20 Jun 2018 06:12:36 +0000
Message-ID: <42291.c398635709@nixpkgs.nixlore.dev>
In-Reply-To: <42291@nixpkgs.nixlore.dev>
References: <42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42291#issuecomment-398635709
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be: https://github.com/NixOS/nixpkgs/blob/9cd3c7a12ee6d131c9ea545c2c75b412b7506673/nixos/modules/services/x11/desktop-managers/gnome3.nix#L103 that unconditionally enabled keyring and thus breaks other stuff?
