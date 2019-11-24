From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sun, 24 Nov 2019 12:57:42 +0000
Message-ID: <74032.rc349922294@nixpkgs.nixlore.dev>
In-Reply-To: <74032.rc349921832@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.rc349921832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r349922294
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -41,19 +41,6 @@ in
>        '';
>      };
>  
> -    networking.hostConf = lib.mkOption {
> -      type = types.lines;
> -      default = "multi on";

Good point. Will update the PR.
