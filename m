From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Sat, 13 Oct 2018 09:04:02 +0000
Message-ID: <48289.rc224954351@nixpkgs.nixlore.dev>
In-Reply-To: <48289.patch.1864f6b30031@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev> <48289.patch.1864f6b30031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#discussion_r224954351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,57 @@
> [...]
> +    config = mkOption {
> +      description = ''
> +        Attrset that is converted and passed as TOML config file.
> +        For available params, see: https://git.io/fxBne
> +      '';
> +      example = literalExample ''
> +        {
> +          sources.public-resolvers = {

This could become the default value, no?
