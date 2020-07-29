From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 16:28:39 +0000
Message-ID: <75584.rc462429983@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc462286978@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc462286978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462429983
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -75,6 +75,11 @@ let
>        inherit (self) runtimeShell;
>      };
>  
> +  pkgsLib = self: super: import ../pkgs-lib {

Not using an overlay anymore now
