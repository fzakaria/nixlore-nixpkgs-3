From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling ntp sync conflict with nixos-rebuild build-vm #2362
Date: Mon, 20 Aug 2018 06:28:42 +0000
Message-ID: <45368.c414210347@nixpkgs.nixlore.dev>
In-Reply-To: <45368@nixpkgs.nixlore.dev>
References: <45368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45368#issuecomment-414210347
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at ```qemu-vm.nix``` - https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix#L531

You are setting a value that is already being set in that module.
