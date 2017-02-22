From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PyZufall: init at 0.13.2
Date: Wed, 22 Feb 2017 20:59:06 +0000
Message-ID: <22981.rc102570796@nixpkgs.nixlore.dev>
In-Reply-To: <22981.rc102453331@nixpkgs.nixlore.dev>
References: <22981@nixpkgs.nixlore.dev> <22981.rc102453331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22981#discussion_r102570796
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzufall/default.nix b/pkgs/development/python-modules/pyzufall/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ${python.interpreter} setup.py nosetests --stop
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://pyzufall.readthedocs.io/de/latest/";
> +    description = "Library for generating random data and sentences in german language";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;

ok, i deleted it and tested build again.
