From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yandex-disk: 0.1.5.948 -> 0.1.5.978, yandex-disk service: add exclude-dirs option
Date: Sat, 12 Nov 2016 09:37:48 +0000
Message-ID: <20356.rc87689936@nixpkgs.nixlore.dev>
In-Reply-To: <20356.rc87689859@nixpkgs.nixlore.dev>
References: <20356@nixpkgs.nixlore.dev> <20356.rc87689859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20356#discussion_r87689936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/yandex-disk.nix b/nixos/modules/services/network-filesystems/yandex-disk.nix
> @@ -55,6 +55,14 @@ in
>          description = "The directory to use for Yandex.Disk storage";
>        };
>  
> +      excludes = mkOption {
> +        default = "";

@jagajaga Done, thanks!
