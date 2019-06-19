From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.17.1 -> 0.20.1
Date: Wed, 19 Jun 2019 08:50:00 +0000
Message-ID: <58343.rc295187569@nixpkgs.nixlore.dev>
In-Reply-To: <58343.patch.75497922a3e0@nixpkgs.nixlore.dev>
References: <58343@nixpkgs.nixlore.dev> <58343.patch.75497922a3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58343#discussion_r295187569
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
> @@ -8,13 +8,13 @@ let
>  
>    pkg = self: stdenv.mkDerivation rec {
>      pname = "hex";
> -    version = "0.17.1";
> +    version = "0.19.0";

`version = "0.20.1";`
