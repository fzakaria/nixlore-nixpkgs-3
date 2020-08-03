From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Mon, 03 Aug 2020 14:28:11 +0000
Message-ID: <48740.rc464449500@nixpkgs.nixlore.dev>
In-Reply-To: <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.patch.3c951a6e9347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r464449500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,131 @@
> [...]
> +          default = false;
> +          description = ''
> +            Open ports in the firewall for the Mirakurun web interface.
> +          '';
> +        };
> +
> +        extraConfig = mkOption {
> +          type = types.attrs;

https://github.com/NixOS/nixpkgs/pull/75584 is now merged, see https://hydra.nixos.org/build/124706541/download/2/nixos/index.html#sec-settings-options how you can use it to improve this module
