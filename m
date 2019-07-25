From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Thu, 25 Jul 2019 19:12:35 +0000
Message-ID: <65001.c515176855@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-515176855
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration happens in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containers.nix

Any idea @arianvp @kampfschlaefer @grahamc?

Maybe upstream has a solution for that. We are not the only people using systemd-nspawn.
