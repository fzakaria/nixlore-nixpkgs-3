From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Sat, 12 Oct 2019 09:42:08 +0000
Message-ID: <67507.rc334229819@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.823d6698bb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r334229819
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -0,0 +1,460 @@
> [...]
> +              Use this option to limit user access to resources.
> +            '';
> +          };
> +          extraArguments = mkOption {
> +            type = types.nullOr types.str;
> +            default = null;
> +            description = ''
> +              Extra arguments for service.

As someone who has never used this program I would appreciate an explanation of what you put here, possibly including a link to the relevant section of upstream documentation.
