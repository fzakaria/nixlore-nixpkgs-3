From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 15:38:18 +0000
Message-ID: <44086.rc236718724@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r236718724
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,181 @@
> [...]
> +      default = pkgs.paperless;
> +      defaultText = "pkgs.paperless";
> +      description = "The Paperless package to use.";
> +    };
> +
> +    manage = mkOption {
> +      type = types.package;
> +      readOnly = true;

Why do you provide the option?
