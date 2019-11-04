From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: fix apply global phpOptions
Date: Mon, 04 Nov 2019 11:47:31 +0000
Message-ID: <72767.rc342011233@nixpkgs.nixlore.dev>
In-Reply-To: <72767.rc341996155@nixpkgs.nixlore.dev>
References: <72767@nixpkgs.nixlore.dev> <72767.rc341996155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72767#discussion_r342011233
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -175,16 +184,7 @@ in {
>          '';
>        };
>  
> -      phpPackage = mkOption {

replace to ?
```
          default = pkgs.php;
          defaultText = "pkgs.php";
```
