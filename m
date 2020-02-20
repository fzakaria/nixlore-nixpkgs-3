From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 21:43:45 +0000
Message-ID: <80552.rc382274250@nixpkgs.nixlore.dev>
In-Reply-To: <80552.rc382070077@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev> <80552.rc382070077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#discussion_r382274250
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
> @@ -6,25 +6,27 @@
> [...]
>  
> -  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib ];
> +  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib numpy ];
>  
>    nativeBuildInputs = [ astropy-helpers ];
>  
> -  checkInputs = [ pytest pytest-astropy ];
> +  checkInputs = [ pytest pytest-astropy pytest-astropy-header ];

Done. Thanks.
