From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: init new module.
Date: Sat, 20 Oct 2018 19:32:20 +0000
Message-ID: <48728.rc226837471@nixpkgs.nixlore.dev>
In-Reply-To: <48728.rc226813485@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev> <48728.rc226813485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728#discussion_r226837471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
> @@ -0,0 +1,96 @@
> [...]
> +        '';
> +      };
> +
> +      silence = mkOption {
> +        default = 0;
> +        type = types.int;
> +        description = ''
> +          Silence.

I see.
Admittedly I didn't find anything useful in the docs as well last night. I'll have a look at the upstream sources, when we add this option, this needs some more documentation IMHO.
