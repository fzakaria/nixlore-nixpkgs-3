From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 15:53:13 +0000
Message-ID: <65283.rc310673979@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310411879@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310411879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310673979
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +        List of default nx agent options.
> +      '';
> +    };
> +
> +    config = mkOption {
> +      type = types.attrsOf types.attrs;
> +      default = {};
> +      description = "x2goserver.conf ini configuration as nix attributes.";

I'll link the man page (for that I'll add it back to `environment.systemPackages`).
