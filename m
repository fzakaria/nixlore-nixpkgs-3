From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 14 Jun 2021 12:58:03 +0000
Message-ID: <48762.rc650923262@nixpkgs.nixlore.dev>
In-Reply-To: <48762.rc230600142@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.rc230600142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r650923262
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,653 @@
> [...]
> +        '';
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "burp";
> +        description = ''
> +          Run server as user

The server but I'm not sure I understand what the question is getting at.
