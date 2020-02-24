From: "brettlyons" <brettlyons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 16:55:46 +0000
Message-ID: <80913.rc383388335@nixpkgs.nixlore.dev>
In-Reply-To: <80913.rc383048989@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.rc383048989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383388335
X-GitHub-Login: brettlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A bitmap programming font optimized for coziness.";
> +    homepage = "https://github.com/slavfox/cozette";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ];

Done :)
