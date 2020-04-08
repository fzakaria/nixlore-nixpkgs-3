From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:55:05 +0000
Message-ID: <84122.rc405229258@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405229258
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -195,9 +192,9 @@ in
> [...]
>  
>          ${optionalString cfg.homeBinInPath ''
> -          # ~/bin if it exists overrides other bin directories.
> -          export PATH="$HOME/bin:$PATH"
> -        ''}
> +        # ~/bin if it exists overrides other bin directories.
> +        export PATH="$HOME/bin:$PATH"
> +      ''}

Should be indented
