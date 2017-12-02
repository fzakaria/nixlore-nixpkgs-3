From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.09.2253.559ebb7ed02 image, both minimal and graphical, fail installation with: `changing mode of '/nix/store/[...]-update-users-groups.pl' to 100444: Read-only file system`
Date: Sat, 02 Dec 2017 20:21:22 +0000
Message-ID: <32242.c348717414@nixpkgs.nixlore.dev>
In-Reply-To: <32242@nixpkgs.nixlore.dev>
References: <32242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32242#issuecomment-348717414
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a different issue, and looks like the problem with the media (incompletely written image, or bad USB connection).

According to the hypothesis that the only issue is `rw` files on some build machines, one of the latest good `release-17.09` images is [nixos-minimal-17.09.2241.f9390d652f9-x86_64-linux.iso](https://hydra.nixos.org/build/65100017/download/1/nixos-minimal-17.09.2241.f9390d652f9-x86_64-linux.iso) made by `lucifer` in https://hydra.nixos.org/build/65100017, and indeed it works.
