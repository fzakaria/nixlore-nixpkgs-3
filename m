From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PyZufall: init at 0.13.2
Date: Sun, 19 Feb 2017 08:03:14 +0000
Message-ID: <22981.rc101911238@nixpkgs.nixlore.dev>
In-Reply-To: <22981.patch.45588a7a7c97@nixpkgs.nixlore.dev>
References: <22981@nixpkgs.nixlore.dev> <22981.patch.45588a7a7c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22981#discussion_r101911238
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzufall/default.nix b/pkgs/development/python-modules/pyzufall/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py nosetests --stop
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://pyzufall.readthedocs.io/de/latest/";
> +    description = "Library zum Erzeugen von zufälligen Daten";

just explain it in English
