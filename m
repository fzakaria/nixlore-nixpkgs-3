From: "indiscipline" <indiscipline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement aria2 service for controlling a daemon via rpc.
Date: Thu, 27 Apr 2017 14:15:13 +0000
Message-ID: <25181.rc113706441@nixpkgs.nixlore.dev>
In-Reply-To: <25181.rc113683864@nixpkgs.nixlore.dev>
References: <25181@nixpkgs.nixlore.dev> <25181.rc113683864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25181#discussion_r113706441
X-GitHub-Login: indiscipline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -0,0 +1,137 @@
> [...]
> +        description = ''
> +          Set RPC secret authorization token.
> +          Read https://aria2.github.io/manual/en/html/aria2c.html#rpc-auth to know how this option value is used.
> +          '';
> +      };
> +      extraArguments = mkOption {
> +        type = types.string;
> +        example = "--rpc-secret=12345 --enable-rpc --rpc-listen-all";

Fixed.
