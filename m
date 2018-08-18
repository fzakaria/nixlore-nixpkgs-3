From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecos: init at 2.0.6
Date: Sat, 18 Aug 2018 15:31:08 +0000
Message-ID: <45292.rc211078987@nixpkgs.nixlore.dev>
In-Reply-To: <45292.patch.65bb0b23b905@nixpkgs.nixlore.dev>
References: <45292@nixpkgs.nixlore.dev> <45292.patch.65bb0b23b905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45292#discussion_r211078987
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A lightweight conic solver for second-order cone programming";
> +    homepage = https://www.embotech.com/ECOS;
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.bhipple ];
> +  };

Please specify `platforms` here as well
