From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 12:38:22 +0000
Message-ID: <39943.rc186068734@nixpkgs.nixlore.dev>
In-Reply-To: <39943.rc185998012@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.rc185998012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r186068734
X-GitHub-Login: bachp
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

I had a more comprehensice description here. But it turned out very long and in the end was more or less the same as was written in the readme of rest-server. So I think I can just copy that in here.
