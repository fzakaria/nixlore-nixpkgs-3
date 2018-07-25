From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Home option to Hoogle Server
Date: Wed, 25 Jul 2018 20:31:43 +0000
Message-ID: <44103.rc205252291@nixpkgs.nixlore.dev>
In-Reply-To: <44103.patch.fefaf3bbe48b@nixpkgs.nixlore.dev>
References: <44103@nixpkgs.nixlore.dev> <44103.patch.fefaf3bbe48b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44103#discussion_r205252291
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
> @@ -43,6 +43,12 @@ in {
>        defaultText = "pkgs.haskellPackages";
>      };
>  
> +    home = mkOption {
> +      type = types.string;

Should be `types.str`
