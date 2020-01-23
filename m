From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Thu, 23 Jan 2020 11:23:04 +0000
Message-ID: <78319.rc370063172@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#discussion_r370063172
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "90cab340f123f1a355f638c47b677c6572a514b2";
> +    sha256 = "1bq7kj33pw1dwsgh0s0pqayfyhpnbvpgw2c1w9scpl5l0hkhg44p";
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [ SDL2 SDL2_mixer ];
> +
> +  preConfigure = ''

You should set `sourceRoot` instead
