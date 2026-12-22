From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] futo-restic-proxy, futo-restic: init; nixos/immich: Option to include FUTO Restic backups packages
Date: Tue, 22 Dec 2026 01:20:22 +0000
Message-ID: <604904.rc5010322708@nixpkgs.nixlore.dev>
In-Reply-To: <604904.rc5001573205@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev> <604904.rc5001573205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904#discussion_r5010322708
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -463,7 +467,18 @@ in
> [...]
> +            pkgs.futo-restic
> +            pkgs.futo-restic-proxy
> +          ]
> +        else
> +          [
> +            pkgs.restic
> +          ]
> +      );

> They endorse literal Nazis.

ughhhh looking for this damnit.
