From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/darkhttpd: module to enable darkhttpd
Date: Mon, 29 Oct 2018 12:50:27 +0000
Message-ID: <48036.rc228910640@nixpkgs.nixlore.dev>
In-Reply-To: <48036.rc228851466@nixpkgs.nixlore.dev>
References: <48036@nixpkgs.nixlore.dev> <48036.rc228851466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48036#discussion_r228910640
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -0,0 +1,85 @@
> [...]
> +        Address to listen on.
> +        Pass `all` to listen on all interfaces.
> +      '';
> +    };
> +
> +    package = mkOption {
> +      default = pkgs.darkhttpd;
> +      type = package;

Also see https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-432277496.
