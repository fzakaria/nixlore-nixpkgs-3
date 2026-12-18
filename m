From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:04:32 +0000
Message-ID: <602901.rc4971012972@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965446093@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965446093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971012972
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218000432.6tv2A-I2dhU8y-BBjsF2csVGuVc1PwiKtYY8DivYxoo@z>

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

Done, thank you!
