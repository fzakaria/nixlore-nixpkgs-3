From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Mon, 03 Oct 2016 14:43:40 +0000
Message-ID: <19176.rc81564398@nixpkgs.nixlore.dev>
In-Reply-To: <19176.rc81480435@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.rc81480435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81564398
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = ''
> +        Configuration Arguments for opentracker
> +        See https://erdgeist.org/arts/software/opentracker/ for all params
> +      '';
> +      default = "";
> +    };
> +
> +    user = mkOption {

removed the code. It might be a good idea to have a pointer to a `good` sample for implementing nixos modules - https://nixos.org/nixos/manual/index.html#sec-writing-modules is pretty much the worst example tbh, it doesn't even use `mkEnableOption`
