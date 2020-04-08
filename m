From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:48:58 +0000
Message-ID: <84122.rc405227715@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405227715
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
> @@ -313,7 +320,7 @@ in {
>          [plugins]
>          ${mkMappedAttrsOrString mergedConfig.plugins}
>        '' + optionalString (mergedConfig.extraConfig != null)
> -          ("\n" + mergedConfig.extraConfig));
> +        ("\n" + mergedConfig.extraConfig));

Need to discuss more on how to approach this.
