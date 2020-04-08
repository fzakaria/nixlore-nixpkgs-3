From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:38:43 +0000
Message-ID: <84122.rc405225149@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405225149
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -18,11 +16,11 @@ let
>        bind_timelimit ${toString config.users.ldap.bind.timeLimit}
>        bind_policy ${config.users.ldap.bind.policy}
>        ${optionalString config.users.ldap.useTLS ''
> -        ssl start_tls
> -      ''}
> +      ssl start_tls
> +    ''}

should be indented
