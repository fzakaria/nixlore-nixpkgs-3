From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Mon, 20 Jan 2020 21:21:10 +0000
Message-ID: <72815.rc368729570@nixpkgs.nixlore.dev>
In-Reply-To: <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368729570
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,76 @@
> [...]
> +{
> +  options.services.dnscrypt-proxy2 = {
> +    enable = mkEnableOption "dnscrypt-proxy2";
> +
> +    config = mkOption {
> +      description = ''
> +        Attrset that is converted and passed as TOML config file.
> +        For available params, see: https://git.io/fxBne

Use the docbook link syntax `<link xlink:href="https://example.com"/>`. Also I don't think the url needs to be shortened, a slightly longer link isn't a problem, and lets the user know where they're going
