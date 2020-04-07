From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Tue, 07 Apr 2020 14:12:01 +0000
Message-ID: <84122.rc404840444@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r404840444
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/alias-with-priority-can-override.nix b/lib/tests/modules/alias-with-priority-can-override.nix
> @@ -39,17 +39,15 @@ with lib;
> [...]
>      # Enable the normal (non-aliased) option.
> -    ( { config, lib, ... }:
> +    ({ config, lib, ... }:
>        {
>          enable = true;
> -      }
> -    )
> +      })

Shouldn't get wrapped
