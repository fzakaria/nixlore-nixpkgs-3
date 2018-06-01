From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "itstool: 2.0.2 -> 2.0.4"
Date: Fri, 01 Jun 2018 06:50:36 +0000
Message-ID: <41339.rc192310465@nixpkgs.nixlore.dev>
In-Reply-To: <41339.patch.2bfa0f9d2538@nixpkgs.nixlore.dev>
References: <41339@nixpkgs.nixlore.dev> <41339.patch.2bfa0f9d2538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41339#discussion_r192310465
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/itstool/default.nix b/pkgs/development/tools/misc/itstool/default.nix
> @@ -2,11 +2,11 @@
>  # We need the same Python as is used to build libxml2Python
>  
>  stdenv.mkDerivation rec {
> -  name = "itstool-2.0.4";
> +  name = "itstool-2.0.2";

Please add a comment that 2.0.4 is broken linking to the upstream issue, so that we do not accidentally update again.
