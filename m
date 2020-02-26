From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: 7.0 -> 7.1 and devicedb updated to latest
Date: Wed, 26 Feb 2020 07:17:26 +0000
Message-ID: <81099.rc384309210@nixpkgs.nixlore.dev>
In-Reply-To: <81099.patch.e85f0a8970e2@nixpkgs.nixlore.dev>
References: <81099@nixpkgs.nixlore.dev> <81099.patch.e85f0a8970e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81099#discussion_r384309210
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  let
> -  version = "7.0";
> +  version = "7.1";
>  
> -  dbrev = "4883";
> -  drivedbBranch = "RELEASE_${builtins.replaceStrings ["."] ["_"] version}_DRIVEDB";
> +  dbrev = "5033";
> +  drivedbBranch = "RELEASE_7_0_DRIVEDB";

Note: there is no dedicated branch for 7.1. The 7.0 branch is supposed to be used for both 7.0 and 7.1.
