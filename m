From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Mon, 30 Mar 2020 05:48:26 +0000
Message-ID: <83224.rc399940245@nixpkgs.nixlore.dev>
In-Reply-To: <83224.rc399773383@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.rc399773383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r399940245
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "92d72896c49b30ad2d50c8e1061ca0681cd23e60";
> +    hash = "sha256:1a66xkw42ad330fvw8i0sawrmg913m8wrq5c85lw5qandkwvxdi6";
> +  };
> +
> +  configurePhase = "./configure";
> +  # nativeBuildInputs = [ make ];
> +  buildInputs = [ ];

I didn't know the attribute.
OK, I've updated as you suggested. Any other problem? 😅
