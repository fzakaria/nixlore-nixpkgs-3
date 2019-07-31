From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.18.1 -> 1.18.2
Date: Wed, 31 Jul 2019 08:10:58 +0000
Message-ID: <65624.rc309089424@nixpkgs.nixlore.dev>
In-Reply-To: <65624.rc309088926@nixpkgs.nixlore.dev>
References: <65624@nixpkgs.nixlore.dev> <65624.rc309088926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65624#discussion_r309089424
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -11,11 +11,11 @@ let
>    pythonForDocs = python3.withPackages (pkgs: with pkgs; [ pygobject3 ]);
>  in stdenv.mkDerivation rec {
>    name = "network-manager-${version}";

ha pname and name differ. Shouldn't the name be `NetworkManager` instead ?
