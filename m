From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: init new module.
Date: Sat, 20 Oct 2018 02:20:01 +0000
Message-ID: <48728.rc226813485@nixpkgs.nixlore.dev>
In-Reply-To: <48728.patch.c0d90b57d68e@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev> <48728.patch.c0d90b57d68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728#discussion_r226813485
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

It would be great if you could add a more descriptive sentence here. I mostly review nixos options when setting up a service (even before reading upstream docs), so some may actually benefit from the documentation here
