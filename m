From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Sat, 30 May 2015 08:47:53 +0000
Message-ID: <7659.c107010652@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-107010652
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently a big difference between nixos-unstable and nixpkgs-unstable: about 10 days. nixos-unstable last updated 16 May, nixpkgs-unstable last updated 26 May.

The latest nixos-unstable is unbootable for me due to #7859.  Is it possible to use nixpkgs-unstable to upgrade or would that be dumb?  I've tried searching for documentation which explains the differences between the channels but I've been unable to find any.  I also don't even see entries for nixos-unstable or nixpkgs-unstable in hydra.nixos.org (which is where I assume the channels get built) so I'm not sure when to expect the channels to be updated.

This is all very confusing for someone quite new to nix and nixos.
