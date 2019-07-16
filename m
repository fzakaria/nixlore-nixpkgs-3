From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Tue, 16 Jul 2019 12:45:44 +0000
Message-ID: <64703.rc303886586@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303886586
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/chronograf.nix b/nixos/modules/services/monitoring/chronograf.nix
> @@ -0,0 +1,97 @@
> [...]
> +      type = types.int;
> +      description = ''
> +        The port where chronograf is going to be listening.
> +      '';
> +    };
> +
> +    dataDir = mkOption {
> +      default = "/var/db/chronograf";

Does this match the upstream default?
