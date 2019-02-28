From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Update recommended nginx settings
Date: Thu, 28 Feb 2019 15:19:05 +0000
Message-ID: <56496.rc261242707@nixpkgs.nixlore.dev>
In-Reply-To: <56496.patch.390b6108a2cd@nixpkgs.nixlore.dev>
References: <56496@nixpkgs.nixlore.dev> <56496.patch.390b6108a2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56496#discussion_r261242707
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -360,7 +361,7 @@ in {
>  
>        services.phpfpm = {
>          phpOptions = phpOptionsExtensions;
> -        phpPackage = pkgs.php71;
> +        phpPackage = pkgs.php73;

Well, if this is hard coded, why is `phpPackages` modifyable? Either both or nothing, everything else just doesn't make any sense
