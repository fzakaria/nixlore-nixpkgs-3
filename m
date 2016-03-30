From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-install cannot run unattended because interactive passwd
Date: Wed, 30 Mar 2016 17:58:19 +0000
Message-ID: <14312.c203553573@nixpkgs.nixlore.dev>
In-Reply-To: <14312@nixpkgs.nixlore.dev>
References: <14312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14312#issuecomment-203553573
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't feel to me like using `nixos-install` for making images is really the best way to do it. We have a lot of image-building machinery in nixpkgs already that just uses Nix to construct appropriately structured filesystems.
