From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Tue, 28 May 2019 01:25:14 +0000
Message-ID: <62113.rc287903057@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r287903057
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +     listen = mkOption {
> +        type = types.string;
> +        default = "0.0.0.0";
> +        description = "IPv4 address to listen on";
> +      };
> +
> +     port = mkOption {

Indentation.
