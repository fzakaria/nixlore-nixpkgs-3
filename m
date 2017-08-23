From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve documentation
Date: Wed, 23 Aug 2017 20:10:51 +0000
Message-ID: <28481.rc134857531@nixpkgs.nixlore.dev>
In-Reply-To: <28481.rc134855066@nixpkgs.nixlore.dev>
References: <28481@nixpkgs.nixlore.dev> <28481.rc134855066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481#discussion_r134857531
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -6,90 +6,101 @@ let
> [...]
> -      example = "https://acme-staging.api.letsencrypt.org/directory";
> -      type = types.string;
> -      description = "Certificate authority ACME server. The default (Let's Encrypt production server) should be fine for most people.";
> -    };
> +          root /srv/http
> +          }
> +        '';
> +        type = types.string

Oops! Sorry about that. And cool, I wasn't aware of `types.lines`. Changes made and squashed with the original commit.
