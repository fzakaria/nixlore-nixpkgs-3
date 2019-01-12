From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improving integration of `nslcd`, PAM and `openldap`.
Date: Sat, 12 Jan 2019 10:43:03 +0000
Message-ID: <53762.rc247309259@nixpkgs.nixlore.dev>
In-Reply-To: <53762.patch.65cfba23af3c@nixpkgs.nixlore.dev>
References: <53762@nixpkgs.nixlore.dev> <53762.patch.65cfba23af3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53762#discussion_r247309259
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ldap.nix b/nixos/tests/ldap.nix
> @@ -61,28 +54,237 @@ in
> [...]
> +            by * read
> +          olcAccess: to dn.base="cn=Subschema"
> +            by * read
> +
> +          dn: olcDatabase=config,cn=config
> +          objectClass: olcDatabaseConfig
> +          olcRootDN: cn=admin,cn=config
> +          #olcRootPW:

trailing whitespace.
