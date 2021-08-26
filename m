From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 26 Aug 2021 12:27:39 +0000
Message-ID: <66415.rc696579799@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.7221585f89c7@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.7221585f89c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r696579799
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
> @@ -0,0 +1,154 @@
> [...]
> +        Note that if you plan to use the live map editor (rather than editing
> +        the maps offline and then nixos-rebuilding), THIS MUST BE WRITEABLE --
> +        copy the deliantra-data someplace writeable (say, /srv/deliantra/data)
> +        and update this option accordingly.
> +      '';
> +    };
> +
> +    runtimeDir = mkOption {

Same as above please.
