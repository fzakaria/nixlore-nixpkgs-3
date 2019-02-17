From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 17 Feb 2019 19:53:21 +0000
Message-ID: <55422.rc257520207@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257513872@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r257520207
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,116 @@
> [...]
> +        type = types.string;
> +        default = "cuda";
> +        description = "cuda or opencl";
> +      };
> +
> +      apiPort = mkOption {
> +        type = types.string;
> +        default = "-3333";

minus indicates read-only mode for api.  indicated in description.
