From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] futo-restic-proxy, futo-restic: init; nixos/immich: Option to include FUTO Restic backups packages
Date: Tue, 22 Dec 2026 01:12:47 +0000
Message-ID: <604904.rc5010267503@nixpkgs.nixlore.dev>
In-Reply-To: <604904.rc5001573205@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev> <604904.rc5001573205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904#discussion_r5010267503
X-GitHub-Login: dotlambda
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

> even if I generally like the company

Please read up on them then. They endorse literal Nazis.
