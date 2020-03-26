From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio3: 3.1.2 -> 3.1.3
Date: Thu, 26 Mar 2020 05:45:05 +0000
Message-ID: <82635.rc398329814@nixpkgs.nixlore.dev>
In-Reply-To: <82635.patch.1b534db1f18a@nixpkgs.nixlore.dev>
References: <82635@nixpkgs.nixlore.dev> <82635.patch.1b534db1f18a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82635#discussion_r398329814
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -1,17 +1,16 @@
> -{ fetchurl, bitwig-studio1, pulseaudio, xorg }:
> +{ stdenv, fetchurl, bitwig-studio2, xorg, ... }:

Why the swap to `...` var args?  And it doesn't look like `stdenv` is used here?
