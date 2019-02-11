From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: systemd service files are not installed
Date: Mon, 11 Feb 2019 22:51:34 +0000
Message-ID: <53538.c462527060@nixpkgs.nixlore.dev>
In-Reply-To: <53538@nixpkgs.nixlore.dev>
References: <53538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53538#issuecomment-462527060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/release-18.09/nixos/modules/services/networking/syncthing.nix#L118 the syncthing module defines a `systemd.services.syncthing`, when you set `services.syncthing.enable` to `true` - I think this can be closed. If not, let me know!
