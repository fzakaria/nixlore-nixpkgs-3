From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:47:31 +0000
Message-ID: <84122.rc405227349@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405227349
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/krb5/default.nix b/nixos/modules/config/krb5/default.nix
> @@ -1,19 +1,19 @@
> [...]
>    cfg = config.krb5;
>  
>    # This is to provide support for old configuration options (as much as is
>    # reasonable). This can be removed after 18.03 was released.
>    defaultConfig = {
>      libdefaults = optionalAttrs (cfg.defaultRealm != null)
> -      { default_realm = cfg.defaultRealm; };
> +    { default_realm = cfg.defaultRealm; };

should be indented
