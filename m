From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auquantoolbox: init at 2.0.8
Date: Fri, 12 Jan 2018 16:23:31 +0000
Message-ID: <33782.rc161265156@nixpkgs.nixlore.dev>
In-Reply-To: <33782.patch.e6e5e2315479@nixpkgs.nixlore.dev>
References: <33782@nixpkgs.nixlore.dev> <33782.patch.e6e5e2315479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33782#discussion_r161265156
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  disabled = isPyPy;
> +  propagatedBuildInputs = [
> +    pandas requests requests-ftp requests-file python-dateutil
> +    pytz numpy urllib3 idna chardet certifi six
> +  ];
> +  doCheck = false;

when disabling tests or builds a comment with a reason should be left
