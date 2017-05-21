From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.logind: add options for lid-switch behavior
Date: Sun, 21 May 2017 14:39:54 +0000
Message-ID: <25971.rc117634569@nixpkgs.nixlore.dev>
In-Reply-To: <25971.patch.23d1c7f4749c@nixpkgs.nixlore.dev>
References: <25971@nixpkgs.nixlore.dev> <25971.patch.23d1c7f4749c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25971#discussion_r117634569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -595,6 +595,25 @@ in
>        '';
>      };
>  
> +    services.logind.lidSwitch = mkOption {
> +      default = "ignore";

Please use the default of logind here.
