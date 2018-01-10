From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Wed, 10 Jan 2018 19:33:02 +0000
Message-ID: <33673.rc160776996@nixpkgs.nixlore.dev>
In-Reply-To: <33673.rc160672940@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.rc160672940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r160776996
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter.nix b/nixos/modules/services/development/jupyter.nix
> @@ -0,0 +1,236 @@
> [...]
> +      description = ''
> +        Name of the group used to run the jupyter service.
> +        Use this if you want to create a group of users that are able to view the notebook directory's content.
> +      '';
> +      example = "users";
> +    };
> +
> +    password = mkOption {

I made a compromise on that, that I think should be agreeable to all.
