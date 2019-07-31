From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.18.1 -> 1.18.2
Date: Wed, 31 Jul 2019 08:16:30 +0000
Message-ID: <65624.rc309091762@nixpkgs.nixlore.dev>
In-Reply-To: <65624.rc309088926@nixpkgs.nixlore.dev>
References: <65624@nixpkgs.nixlore.dev> <65624.rc309088926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65624#discussion_r309091762
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -11,11 +11,11 @@ let
>    pythonForDocs = python3.withPackages (pkgs: with pkgs; [ pygobject3 ]);
>  in stdenv.mkDerivation rec {
>    name = "network-manager-${version}";

>  Shouldn't the name be NetworkManager instead ?

Nope, nixpkgs manual says derivation names shouldn't be formatted that way.
