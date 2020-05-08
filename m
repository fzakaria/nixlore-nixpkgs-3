From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{modules,tests}/teeworlds: init
Date: Fri, 08 May 2020 21:56:42 +0000
Message-ID: <87178.rc422394483@nixpkgs.nixlore.dev>
In-Reply-To: <87178.patch.6d1ca7db4abb@nixpkgs.nixlore.dev>
References: <87178@nixpkgs.nixlore.dev> <87178.patch.6d1ca7db4abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87178#discussion_r422394483
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
> @@ -0,0 +1,119 @@
> [...]
> +        '';
> +      };
> +
> +      rconPassword = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          Password to access the remote console. If not set, a random generated is displayed in the server log.

```suggestion
          Password to access the remote console. If not set, a randomly generated one is displayed in the server log.
```
