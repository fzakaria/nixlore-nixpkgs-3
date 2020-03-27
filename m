From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quorum: init
Date: Fri, 27 Mar 2020 18:30:47 +0000
Message-ID: <83309.rc399463388@nixpkgs.nixlore.dev>
In-Reply-To: <83309.rc399450418@nixpkgs.nixlore.dev>
References: <83309@nixpkgs.nixlore.dev> <83309.rc399450418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83309#discussion_r399463388
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quorum.nix b/nixos/modules/services/networking/quorum.nix
> @@ -0,0 +1,231 @@
> [...]
> +    users.users.${cfg.user} = {
> +      name = cfg.user;
> +      group = cfg.group;
> +      description = "Quorum daemon user";
> +      home = dataDir;
> +      isSystemUser = true;
> +    };
> +    users.groups.${cfg.group} = {

Noice.
