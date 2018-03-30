From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] assorted cleanups
Date: Fri, 30 Mar 2018 08:34:04 +0000
Message-ID: <38111.rc178254639@nixpkgs.nixlore.dev>
In-Reply-To: <38111.patch.02da27de5293@nixpkgs.nixlore.dev>
References: <38111@nixpkgs.nixlore.dev> <38111.patch.02da27de5293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38111#discussion_r178254639
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
> @@ -72,59 +72,59 @@ let
>  in
>  {
>    options = {
> -    dysnomia = {
> -      
> +    services.dysnomia = {

Maybe add `dysnomia` as an alias with a rename warning?
