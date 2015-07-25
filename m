From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ARM SD card image expressions
Date: Sat, 25 Jul 2015 18:17:10 +0000
Message-ID: <8978.c124868978@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978#issuecomment-124868978
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, these images can't be cross compiled (maybe it should indeed assert `stdenv.isArm` or something).

As for the untracked popcorn-time thing, https://github.com/NixOS/nixpkgs/blob/6948c3ab80797770bc584e521b5c5a8ca02b495e/nixos/modules/installer/cd-dvd/channel.nix probably pulls it (I don't know exactly how, but... ;)

_EDIT:_ not `clone-config.nix`, but `channel.nix`
