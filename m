From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Wed, 18 Apr 2018 17:55:07 +0000
Message-ID: <39117.rc182515756@nixpkgs.nixlore.dev>
In-Reply-To: <39117.patch.9b4b21c6abba@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev> <39117.patch.9b4b21c6abba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#discussion_r182515756
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -97,13 +93,17 @@ stdenv.mkDerivation rec {
> [...]
> +      and containers. Very versatile and customizable.
> +      Package provides:
> +      CLI - `HandbrakeCLI`
> +      GTK+ GUI - `ghb`
>      '';
>      license = licenses.gpl2;
> -    maintainers = with maintainers; [ wmertens ];
> +    maintainers = with maintainers; [ Anton-Latukha wmertens ];

Added myself as  a maintainer of package, by suggestion from _peterhoeg_ in https://github.com/NixOS/nixpkgs/pull/38811#issuecomment-382199827.
