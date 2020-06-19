From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Fri, 19 Jun 2020 11:24:58 +0000
Message-ID: <85613.rc442785417@nixpkgs.nixlore.dev>
In-Reply-To: <85613.rc436527029@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.rc436527029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r442785417
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +      enable = mkEnableOption "rutorrent";
> +
> +      hostName = mkOption {
> +        type = types.str;
> +        description = "FQDN for the rutorrent instance.";
> +      };
> +
> +      home = mkOption {

Yes.
