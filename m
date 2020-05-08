From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Fri, 08 May 2020 12:25:57 +0000
Message-ID: <85687.rc422113689@nixpkgs.nixlore.dev>
In-Reply-To: <85687.rc412451091@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.rc412451091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r422113689
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
> @@ -0,0 +1,296 @@
> [...]
> +        type = types.listOf types.str;
> +        default = [ "super" "administrators" ];
> +        description = ''
> +          The realm where users are allowed to login as administrators.
> +        '';
> +      };
> +
> +      databaseURI = mkOption {

hardcoded the option for now, should be fine for nearly everyone anyway
