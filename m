From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 16 Nov 2016 21:04:53 +0000
Message-ID: <20471.c261071292@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261071292
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do, but that's just the nix-env inside the chroot inside nixos-install that's copying derivations from the nix store of the qemu VM onto the new filesystem that's being created.

Fetching here probably mean some substituter is involved, not the network?
