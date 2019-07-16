From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 20:26:55 +0000
Message-ID: <64309.rc304103672@nixpkgs.nixlore.dev>
In-Reply-To: <64309.rc304031168@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.rc304031168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304103672
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,149 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Additional configuration to pass to clight.conf.
> +      '';
> +    };
> +
> +    extraOptions = mkOption {

I'm not entirely sure I interpreted this correctly but I think I did it?
