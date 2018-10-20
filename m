From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/eternal-terminal: init new module.
Date: Sat, 20 Oct 2018 06:37:14 +0000
Message-ID: <48728.rc226818332@nixpkgs.nixlore.dev>
In-Reply-To: <48728.rc226813485@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev> <48728.rc226813485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728#discussion_r226818332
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

Ah, I actually don't know what this one does, and I can't find it in the doc. It's simply used in the provided upstream config file :/

Perhaps another ET user might know? Definitely happy to upgrade this description.
