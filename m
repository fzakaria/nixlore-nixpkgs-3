From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plexpy: init at 1.4.25
Date: Sun, 29 Oct 2017 14:23:22 +0000
Message-ID: <30847.rc147582700@nixpkgs.nixlore.dev>
In-Reply-To: <30847.patch.95dc36235ce2@nixpkgs.nixlore.dev>
References: <30847@nixpkgs.nixlore.dev> <30847.patch.95dc36235ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30847#discussion_r147582700
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plexpy.nix b/nixos/modules/services/misc/plexpy.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +      port = mkOption {
> +        type = types.int;
> +        default = 8181;
> +        description = "TCP port where PlexPy listens.";
> +      };
> +
> +      openFirewall = mkOption {

This is not used anywhere anymore.
