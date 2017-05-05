From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ltc_scrypt: init at 1.0
Date: Fri, 05 May 2017 19:22:53 +0000
Message-ID: <25542.rc115070542@nixpkgs.nixlore.dev>
In-Reply-To: <25542.rc115069201@nixpkgs.nixlore.dev>
References: <25542@nixpkgs.nixlore.dev> <25542.rc115069201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25542#discussion_r115070542
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13940,6 +13940,23 @@ in {
> [...]
> +      inherit pname version;
> +      sha256 = "1h90hh3iw4i7zs7jgskdjlk8gi97b3v2zqsxdfwdvhrrnhpvv856";
> +    };
> +
> +    meta = {
> +      description = "Bindings for scrypt proof of work used by Litecoin";
> +      homepage = https://pypi.python.org/pypi/ltc_scrypt;
> +      maintainers = with maintainers; [ asymmetric ];

Actually, looking at the source, it's taken from cperciva's tarsnap, and the license is similar to [this one](https://github.com/Tarsnap/scrypt/blob/master/COPYRIGHT).

Since it's not a standard license, what should I do?
