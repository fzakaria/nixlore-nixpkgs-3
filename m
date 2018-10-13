From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules: services.syncthing add guiAddress parameter
Date: Sat, 13 Oct 2018 22:53:10 +0000
Message-ID: <48119.rc224974147@nixpkgs.nixlore.dev>
In-Reply-To: <48119.rc224963794@nixpkgs.nixlore.dev>
References: <48119@nixpkgs.nixlore.dev> <48119.rc224963794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48119#discussion_r224974147
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -16,6 +16,14 @@ in {
>          available on http://127.0.0.1:8384/.
>        '';
>  
> +      guiAddress = mkOption {
> +        type = types.string;
> +        default = "127.0.0.1:8384";
> +        description = ''
> +          Override GUI listen address.

Done
