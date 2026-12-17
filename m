From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:32:12 +0000
Message-ID: <602901.rc4965446093@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.b2e61ea77189@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.b2e61ea77189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4965446093
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217163212.Y0bAlX6PRa0tuxLuXhqLzcrrrAz4U7spOHCJwL_x5pA@z>

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -1,151 +1,248 @@
> [...]
> -    users.users.${hansUser} = {
> -      description = "Hans daemon user";
> -      isSystemUser = true;
> -    };
>    };
> 
> -  meta.maintainers = [ ];
> +  meta.maintainers = with lib.maintainers; [ friedrich ];

feel free to add me, `paumr` as a second maintainer.
