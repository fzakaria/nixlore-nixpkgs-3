From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontin, fontinsans: init
Date: Tue, 03 Jul 2018 14:25:13 +0000
Message-ID: <42675.rc199826938@nixpkgs.nixlore.dev>
In-Reply-To: <42675.patch.1f07872f774d@nixpkgs.nixlore.dev>
References: <42675@nixpkgs.nixlore.dev> <42675.patch.1f07872f774d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42675#discussion_r199826938
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fontin-sans/default.nix b/pkgs/data/fonts/fontin-sans/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchzip }:
> +fetchzip rec {

Nitpick: `rec` isn't needed (both derivations).
