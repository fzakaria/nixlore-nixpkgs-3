From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedrive: 2.3.10 -> 2.3.11
Date: Wed, 13 Nov 2019 19:26:19 +0000
Message-ID: <73360.rc345955833@nixpkgs.nixlore.dev>
In-Reply-To: <73360.patch.8d682cc1b505@nixpkgs.nixlore.dev>
References: <73360@nixpkgs.nixlore.dev> <73360.patch.8d682cc1b505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73360#discussion_r345955833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -7,14 +7,14 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "onedrive";
> -  version = "2.3.10";
> +  pname = "onedrive-abraunegg";

I would revert this change, it's so that the bot can pick up the right package in repology

https://repology.org/projects/?search=onedrive&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=
