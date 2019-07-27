From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgdata: add gnome-online-accounts to propagatedBuildInputs
Date: Sat, 27 Jul 2019 05:09:01 +0000
Message-ID: <65442.rc307953498@nixpkgs.nixlore.dev>
In-Reply-To: <65442.patch.9a2bddfc127a@nixpkgs.nixlore.dev>
References: <65442@nixpkgs.nixlore.dev> <65442.patch.9a2bddfc127a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65442#discussion_r307953498
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgdata/default.nix b/pkgs/development/libraries/libgdata/default.nix
> @@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    propagatedBuildInputs = [
> +    gnome3.gnome-online-accounts

Probably should remove this from `buildInputs` then.
