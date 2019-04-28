From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documize-module: refactor and add more options
Date: Sun, 28 Apr 2019 05:49:52 +0000
Message-ID: <60309.rc279178411@nixpkgs.nixlore.dev>
In-Reply-To: <60309.rc279169877@nixpkgs.nixlore.dev>
References: <60309@nixpkgs.nixlore.dev> <60309.rc279169877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60309#discussion_r279178411
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documize.nix b/nixos/modules/services/web-apps/documize.nix
> @@ -3,65 +3,119 @@
> [...]
> -        type = types.port;
> -        example = 3000;
> -        description = ''
> -          Which TCP port to serve.
> -        '';
> -      };
> +    port = mkOption {
> +      type = types.int;

didn't know that one existed. thanks! :)
