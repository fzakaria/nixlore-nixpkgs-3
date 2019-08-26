From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Mon, 26 Aug 2019 09:28:49 +0000
Message-ID: <64738.rc317525292@nixpkgs.nixlore.dev>
In-Reply-To: <64738.rc317521231@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.rc317521231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r317525292
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/magnetico.nix b/nixos/modules/services/networking/magnetico.nix
> @@ -0,0 +1,211 @@
> [...]
> +      description = ''
> +        Address the web interface will listen to.
> +      '';
> +    };
> +
> +    web.port = mkOption {
> +      type = types.port;
> +      default = 0;

Correct, it's what the software does by default. Do you think I should pick an arbitrary port?
