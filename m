From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quakespasm: init at 0.92.1
Date: Mon, 01 May 2017 12:56:27 +0000
Message-ID: <25160.rc114122554@nixpkgs.nixlore.dev>
In-Reply-To: <25160.patch.bbf114cf228b@nixpkgs.nixlore.dev>
References: <25160@nixpkgs.nixlore.dev> <25160.patch.bbf114cf228b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25160#discussion_r114122554
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      some graphical niceities, and numerous bug-fixes and other improvements.
> +      Quakespasm utilizes either the SDL or SDL2 frameworks, so choose which one 
> +      works best for you. SDL is probably less buggy, but SDL2 has nicer features 
> +      and smoother mouse input - though no CD support.
> +    '';
> +  
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainer = stdenv.lib.maintainers.m3tti;

We only support `maintainers` (and then it is a list).

And then you could squash into one commit and force-push to the PR branch.
