From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 28 Apr 2019 13:42:17 +0000
Message-ID: <59211.rc279195387@nixpkgs.nixlore.dev>
In-Reply-To: <59211.r231469215@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.r231469215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r279195387
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,96 @@
> [...]
> +    configOptions = mkOption {
> +      type = types.attrs;
> +      description = ''
> +        This options will be transform in YAML configuration file for the bridge
> +
> +        Look <link xlink:href="https://github.com/tulir/mautrix-whatsapp/wiki/Bridge-setup">here</link> for documentation.
> +      '';
> +      example = ''

You can do `example = { ... }` and have syntax highlighting in the docs.
