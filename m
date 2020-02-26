From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk 5.2.2 fails to start
Date: Wed, 26 Feb 2020 03:45:47 +0000
Message-ID: <81074.c591224026@nixpkgs.nixlore.dev>
In-Reply-To: <81074@nixpkgs.nixlore.dev>
References: <81074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81074#issuecomment-591224026
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind adding `hardware.opengl.driSupport32Bit = true;` to your configuration.nix, doing a `sudo nixos-rebuild switch`, verifying that `/run/opengl-driver-32` is present and trying again?
