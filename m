From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Thu, 04 Oct 2018 21:31:47 +0000
Message-ID: <47159.rc222834017@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc222815045@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc222815045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r222834017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,463 @@
> [...]
> +          The full path to a file that contains the admin's password.
> +        '';
> +      };
> +
> +      extraTrustedDomains = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = ''

The least we can do is to add it to the description.
