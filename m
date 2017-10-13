From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: qt4 -> qt5; 1.8.0 -> 1.8.1
Date: Fri, 13 Oct 2017 04:38:15 +0000
Message-ID: <30342.rc144464606@nixpkgs.nixlore.dev>
In-Reply-To: <30342.patch.b2c1020a682d@nixpkgs.nixlore.dev>
References: <30342@nixpkgs.nixlore.dev> <30342.patch.b2c1020a682d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30342#discussion_r144464606
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcl/default.nix b/pkgs/development/libraries/pcl/default.nix
> @@ -1,34 +1,29 @@
> [...]
>      rev = name;
> -    sha256 = "1pki4y7mc2dryxc8wa7rs4hg74qab80rpy90jnw3j8fzf09kxcll";
> +    sha256 = "05wvqqi2fyk5innw4mg356r71c1hmc9alc7xkf4g81ds3b3867xq";
>    };
>  
>    enableParallelBuilding = true;
>  
>    nativeBuildInputs = [ pkgconfig ];

cmake should also go into nativeBuildInputs.
