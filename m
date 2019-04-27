From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: 1.0.48 -> 1.2.9
Date: Sat, 27 Apr 2019 06:58:03 +0000
Message-ID: <60290.rc279145816@nixpkgs.nixlore.dev>
In-Reply-To: <60290.patch.75ba29da6867@nixpkgs.nixlore.dev>
References: <60290@nixpkgs.nixlore.dev> <60290.patch.75ba29da6867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60290#discussion_r279145816
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kanboard/default.nix b/pkgs/applications/misc/kanboard/default.nix
> @@ -1,12 +1,14 @@
> -{ stdenv, fetchzip }:
> +{ stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation rec {
>    name = "kanboard-${version}";

update to `pname` rather ? I find it more elegant :p
