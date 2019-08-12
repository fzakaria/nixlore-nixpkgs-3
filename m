From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fuse: init
Date: Mon, 12 Aug 2019 11:41:37 +0000
Message-ID: <66480.rc312883064@nixpkgs.nixlore.dev>
In-Reply-To: <66480.rc312775711@nixpkgs.nixlore.dev>
References: <66480@nixpkgs.nixlore.dev> <66480.rc312775711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66480#discussion_r312883064
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fuse.nix b/nixos/modules/programs/fuse.nix
> @@ -0,0 +1,37 @@
> [...]
> +      '';
> +    };
> +
> +    userAllowOther = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +	Allow non-root users to specify the allow_other or allow_root mount

I somehow completely missed that, thanks :)
