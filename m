From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 22:27:20 +0000
Message-ID: <32465.rc155890268@nixpkgs.nixlore.dev>
In-Reply-To: <32465.patch.c6fd8415a63e@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.patch.c6fd8415a63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155890268
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -1,30 +1,45 @@
> [...]
>    src = fetchurl {
>      url = "http://williambrent.conflations.com/pd/timbreID-${version}-src.zip";
> -    sha256 = "02rnkb0vpjxrr60c3hryv7zhyjpci2mi9dk27kjxpj5zp26gjk0p";
> +    sha256 = "14k2xk5zrzrw1zprdbwx45hrlc7ck8vq4drpd3l455i5r8yk4y6b";
>    };
>  
> -  buildInputs = [ unzip puredata ];
> +  buildInputs = [ unzip puredata fftwSinglePrec ];

`fftw`.
