From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: add configDir option
Date: Sun, 09 Oct 2016 15:15:53 +0000
Message-ID: <19289.rc82524403@nixpkgs.nixlore.dev>
In-Reply-To: <19289.patch.f3404b71a7a7@nixpkgs.nixlore.dev>
References: <19289@nixpkgs.nixlore.dev> <19289.patch.f3404b71a7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19289#discussion_r82524403
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -53,6 +53,13 @@ in
>          description = "The database directory.";
>        };
>  
> +      configDir = mkOption {
> +        type = types.path;
> +        default = "";
> +        description = "Use this optional config directory instead of using slapd.conf";
> +	example = "/var/db/slapd.d";

Indentation is off
