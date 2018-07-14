From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: 3.4.3 -> 3.6.1
Date: Sat, 14 Jul 2018 16:29:46 +0000
Message-ID: <43430.rc202519369@nixpkgs.nixlore.dev>
In-Reply-To: <43430.patch.0cf4c904697b@nixpkgs.nixlore.dev>
References: <43430@nixpkgs.nixlore.dev> <43430.patch.0cf4c904697b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43430#discussion_r202519369
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex-registry-snapshot.nix b/pkgs/development/beam-modules/hex-registry-snapshot.nix
> @@ -2,15 +2,14 @@
> [...]
> -    version = "0.0.0+build.${rev}";
> +    rev = "11d7a24e9f53f52490ce255a6248e71128e73aa1";
> +    version = "20180712.${rev}";
>  
> -    # src = /home/gleber/code/erl/hex-pm-registry-snapshots;
>      src = fetchFromGitHub {
> -        owner = "erlang-nix";
> +        owner = "tazjin";

Please revert back to `erlang-nix`
