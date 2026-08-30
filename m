From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 01:50:21 +0000
Message-ID: <533760.rc3888201017@nixpkgs.nixlore.dev>
In-Reply-To: <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.patch.4fc86aa7eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3888201017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830015021.nTckXSOrAQRlZ7m7thUzxvfG0VWGPGtjVNrMdEKqjVc@z>

> diff --git a/nixos/modules/services/web-apps/oxibooru.nix b/nixos/modules/services/web-apps/oxibooru.nix
> @@ -0,0 +1,387 @@
> [...]
> +        ] { };
> +      };
> +
> +      database = {
> +        host = mkOption {
> +          type = types.str;
> +          default = "localhost";
> +          example = "192.168.1.2";

Why not use unix sockets?
