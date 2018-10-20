From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: init new module.
Date: Sat, 20 Oct 2018 20:41:03 +0000
Message-ID: <48728.rc226839652@nixpkgs.nixlore.dev>
In-Reply-To: <48728.rc226813485@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev> <48728.rc226813485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728#discussion_r226839652
X-GitHub-Login: qolii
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

Thanks for finding this. I'll add some extra words.

The argument situation with et looks like a real mess, documentation wise. It seems like there are loads of them. I think we could probably add more later, but for now this is a reasonable subset.
