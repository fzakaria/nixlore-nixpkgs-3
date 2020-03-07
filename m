From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomatrix: init at 101.0.0
Date: Sat, 07 Mar 2020 01:56:29 +0000
Message-ID: <81799.rc389216597@nixpkgs.nixlore.dev>
In-Reply-To: <81799.patch.8e8090838748@nixpkgs.nixlore.dev>
References: <81799@nixpkgs.nixlore.dev> <81799.patch.8e8090838748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81799#discussion_r389216597
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gomatrix/default.nix b/pkgs/applications/misc/gomatrix/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "gomatrix";
> +    rev = "v${version}";
> +    sha256 = "1wq55rvpyz0gjn8kiwwj49awsmi86zy1fdjcphzgb7883xalgr2m";
> +  };
> +
> +  modSha256 = "13higizadnf4ypk8qn1b5s6mdg7n6l3indb43mjp1b4cfzjsyl91";
> +
> +  buildInputs = [ ];

those empty variables seem unnecessary?
