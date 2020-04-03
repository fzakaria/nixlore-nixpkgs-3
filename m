From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:42:49 +0000
Message-ID: <84122.rc402793698@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402793698
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/alias-with-priority.nix b/lib/tests/modules/alias-with-priority.nix
> @@ -39,17 +39,15 @@ with lib;
> [...]
>          enableAlias = lib.mkDefault false;
> -      }
> -    )
> +      })
>  
>      # Enable the normal (non-aliased) option.
> -    ( { config, lib, ... }:
> +    ({ config, lib, ... }:

Shouldn't get wrapped
