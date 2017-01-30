From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides in ~/.nixpkgs/config.nix overwrites /etc/nixos/configuration.nix
Date: Mon, 30 Jan 2017 07:25:20 +0000
Message-ID: <22259.c275995047@nixpkgs.nixlore.dev>
In-Reply-To: <22259@nixpkgs.nixlore.dev>
References: <22259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22259#issuecomment-275995047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a symlink: `ln -s /etc/nixos/nixpkgs-config.nix ~/.nixpkgs/config.nix`, but importing would do basically the same thing.
