From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Sat, 26 Oct 2019 15:08:24 +0000
Message-ID: <63589.rc339303497@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc339295392@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc339295392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r339303497
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,172 @@
> [...]
> +        '';
> +      };
> +
> +      serviceDependencies = mkOption {
> +        type = with types; listOf str;
> +        default = [ ];
> +        example = literalExample ''
> +          [ "matrix-synapse.service" ]

Good idea! Added.
