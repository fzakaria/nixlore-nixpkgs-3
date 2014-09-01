From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is broken on master (openvswitch)
Date: Mon, 01 Sep 2014 22:58:29 +0000
Message-ID: <3928.c54095941@nixpkgs.nixlore.dev>
In-Reply-To: <3928@nixpkgs.nixlore.dev>
References: <3928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3928#issuecomment-54095941
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: anonymous function at /home/cray/nixpkgs/pkgs/os-specific/linux/openvswitch/default.nix:1:1 called without required argument `perl510', at /home/cray/nixpkgs/lib/customisation.nix:58:12

Changed perl510 → perl
