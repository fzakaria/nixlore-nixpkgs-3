From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unified-remote: init at 3.6.0.745
Date: Mon, 23 Oct 2017 13:14:07 +0000
Message-ID: <30668.rc146259213@nixpkgs.nixlore.dev>
In-Reply-To: <30668.patch.50bbd596597a@nixpkgs.nixlore.dev>
References: <30668@nixpkgs.nixlore.dev> <30668.patch.50bbd596597a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30668#discussion_r146259213
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/unified-remote.nix b/nixos/modules/services/web-apps/unified-remote.nix
> @@ -0,0 +1,132 @@
> [...]
> +            Changing the Unified Remote ports declaratively is currently unsupported.
> +        '';
> +      };
> +
> +      stateDir = mkOption {
> +        type = types.path;
> +        default = "/var/lib/unified-remote";
> +        description = "Path to the state dir";

"dir" is not a word. Also, sentences should end with a period.
