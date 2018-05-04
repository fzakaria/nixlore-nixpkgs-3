From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 06:25:17 +0000
Message-ID: <39943.rc185998012@nixpkgs.nixlore.dev>
In-Reply-To: <39943.patch.7f53ee8412b6@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.patch.7f53ee8412b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r185998012
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +        This can be useful when backing up systems that have a potential of being hacked.
> +      '';
> +    };
> +
> +    privateRepos = mkOption {
> +      default = false;
> +      type = types.bool;
> +      description = "Enable private repos.";

Maybe this could be a little more self-explanatory?
