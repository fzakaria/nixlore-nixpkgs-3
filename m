From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unified-remote: init at 3.6.0.745
Date: Mon, 23 Oct 2017 13:13:17 +0000
Message-ID: <30668.rc146259021@nixpkgs.nixlore.dev>
In-Reply-To: <30668.patch.50bbd596597a@nixpkgs.nixlore.dev>
References: <30668@nixpkgs.nixlore.dev> <30668.patch.50bbd596597a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30668#discussion_r146259021
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/unified-remote.nix b/nixos/modules/services/web-apps/unified-remote.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          Whether to enable Unified Remote Server
> +

Note that all this formatting will not show up in the manual.
