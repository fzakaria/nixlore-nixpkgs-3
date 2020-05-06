From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.ldap: remove
Date: Wed, 06 May 2020 12:07:23 +0000
Message-ID: <87004.rc420738904@nixpkgs.nixlore.dev>
In-Reply-To: <87004.rc420725212@nixpkgs.nixlore.dev>
References: <87004@nixpkgs.nixlore.dev> <87004.rc420725212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87004#discussion_r420738904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -242,6 +242,12 @@ in
>        }
>      ];
>  
> +    warnings = [ ''
> +      The openldap module is unmaintained and staged for removal.
> +      If you use it, please fix it and remove this message.
> +      See https://github.com/NixOS/nixpkgs/issues/86305 for details.

Add me as a maintainer than.
