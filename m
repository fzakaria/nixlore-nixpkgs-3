From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 18:25:38 +0000
Message-ID: <87702.rc424643804@nixpkgs.nixlore.dev>
In-Reply-To: <87702.rc424151838@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev> <87702.rc424151838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#discussion_r424643804
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -5,26 +5,71 @@ with lib;
> [...]
> +            group = "mygroup";
> +            rotate = "weekly";
> +            keep = 5;
> +          };
> +        };
>        };
>  
>        config = mkOption {

`grep` for `mkRenamedOptionModule` to see examples. This becomes seamless to the user.
