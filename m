From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Wed, 06 Jun 2018 08:53:35 +0000
Message-ID: <41499.rc193338779@nixpkgs.nixlore.dev>
In-Reply-To: <41499.r126287247@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev> <41499.r126287247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#discussion_r193338779
X-GitHub-Login: nalimilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/0.7.nix b/pkgs/development/compilers/julia/0.7.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +  libuvVersion = "be317349252699670131395f125c3861d793ca86";
> +  libuv = fetchurl {
> +    url = "https://api.github.com/repos/JuliaLang/libuv/tarball/${libuvVersion}";
> +    sha256 = "0s6dik373yvpj8xxmps3wasr6s5wrzbccpfw7vzlclbgxlpyjq0i";
> +  };
> +
> +  rmathVersion = "0.1";

Rmath isn't needed anymore for Julia 0.7.
