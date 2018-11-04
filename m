From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Sun, 04 Nov 2018 19:07:02 +0000
Message-ID: <49734.rc230600984@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc230584958@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc230584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r230600984
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -0,0 +1,103 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        If enabled, run dockd as a systemd user service.
> +      '';
> +    };
> +
> +    dockedConfPath = mkOption {

So it's more of configuration management tool. That makes sense. Could you add this information in the option descriptions?
