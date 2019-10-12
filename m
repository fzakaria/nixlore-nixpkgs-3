From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Sat, 12 Oct 2019 20:49:40 +0000
Message-ID: <67507.rc334252853@nixpkgs.nixlore.dev>
In-Reply-To: <67507.rc334229716@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.rc334229716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r334252853
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,460 @@
> [...]
> +        Use this option to configure name resolution and DNS caching.
> +      '';
> +    };
> +    extraConfig = mkOption {
> +      type = types.nullOr types.lines;
> +      default = null;
> +      description = ''
> +        Extra configuration, appended to the 3proxy configuration file.

Please wrap links like so `<link xlink:href="https://github.com/z3APA3A/3proxy/wiki/3proxy.cfg"/>` for easy clicking.
