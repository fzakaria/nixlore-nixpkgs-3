From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add versioning
Date: Thu, 14 Nov 2019 15:55:17 +0000
Message-ID: <73405.rc346395783@nixpkgs.nixlore.dev>
In-Reply-To: <73405.patch.fc58c10a92f7@nixpkgs.nixlore.dev>
References: <73405@nixpkgs.nixlore.dev> <73405.patch.fc58c10a92f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73405#discussion_r346395783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -220,6 +221,70 @@ in {
>                  '';
>                };
>  
> +
> +              versioning = mkOption {
> +                default = null;
> +                description = ''
> +                  how to keep changed/deleted files with syncthing.

Capital letter to start description
