From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Wed, 13 Nov 2019 23:20:54 +0000
Message-ID: <68604.rc346055437@nixpkgs.nixlore.dev>
In-Reply-To: <68604.rc345976624@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.rc345976624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r346055437
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,191 @@
> [...]
> +        default = null;
> +        description = "SSL certificate file path.";
> +      };
> +
> +      keyFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = "SSL key file path.";

Updated.
