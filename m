From: "mir06" <mir06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberfa: init at 1.7.0
Date: Mon, 24 Feb 2020 08:40:55 +0000
Message-ID: <79842.rc383133355@nixpkgs.nixlore.dev>
In-Reply-To: <79842.rc383026991@nixpkgs.nixlore.dev>
References: <79842@nixpkgs.nixlore.dev> <79842.rc383026991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79842#discussion_r383133355
X-GitHub-Login: mir06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liberfa/default.nix b/pkgs/development/libraries/liberfa/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  preConfigure = "./bootstrap.sh";
> +  
> +  configureFlags = [ "--enable-shared" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "ERFA is a C library containing key algorithms for astronomy, and is based on the SOFA library published by the International Astronomical Union (IAU).";
> +    homepage = https://github.com/liberfa/erfa;
> +    license = https://github.com/liberfa/erfa/blob/master/LICENSE;

Put quotes around the strings.
