From: "thadguidry" <thadguidry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhab: init at 2.5.9 and NixOS module [WIP]
Date: Sat, 28 Nov 2026 09:18:14 +0000
Message-ID: <63814.rc4726363026@nixpkgs.nixlore.dev>
In-Reply-To: <63814.patch.8c4f86e7fbca@nixpkgs.nixlore.dev>
References: <63814@nixpkgs.nixlore.dev> <63814.patch.8c4f86e7fbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63814#discussion_r4726363026
X-GitHub-Login: thadguidry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openhab.nix b/nixos/modules/services/home-automation/openhab.nix
> @@ -0,0 +1,372 @@
> [...]
> +        '';
> +      };
> +    };
> +
> +    java = {
> +      package = mkOption {
> +        default = pkgs.jre8;
> +        example = "pkgs.oraclejdk8";

```suggestion
        example = "pkgs.openjdk21";
```
