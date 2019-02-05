From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Tue, 05 Feb 2019 00:35:12 +0000
Message-ID: <55179.rc253701208@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc253695542@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc253695542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r253701208
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,148 @@
> [...]
> +          '';
> +          example = "nobody:nogroup";
> +        };
> +
> +        volumes = mkOption {
> +          # Note: these are "src:dst" lists so it's possible for `src`
> +          # to refer to a /nix/store path, and for `dst` to include
> +          # mount options.

done.
