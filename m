From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 10 Apr 2019 21:06:18 +0000
Message-ID: <59211.rc274160691@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc273596071@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc273596071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r274160691
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,48 @@
> [...]
> +        Whether to enable mautrix-whatsapp, a puppeting bridge between Matrix and WhatsApp.
> +
> +        See <link xlink:href="https://github.com/tulir/mautrix-whatsapp/wiki/Bridge-setup">here</link> for documentation.
> +     '';
> +    };
> +
> +    config = mkOption {
> +      type = types.lines;

@Ma27 have you an idea to integrate generated number (as_token and hs_token) to this type of configuration ?
