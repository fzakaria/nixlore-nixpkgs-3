From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:24:43 +0000
Message-ID: <84122.rc402784628@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402784628
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -18,94 +18,96 @@ rec {
> [...]
> +      # used as the base path for disabledModules.
> +      specialArgs ? { }
> +    , # This would be remove in the future, Prefer _module.args option instead.
> +      args ? { }
> +    , # This would be remove in the future, Prefer _module.check option instead.
> +      check ? true
> +    }:
> +      let

This shouldn't be indented
