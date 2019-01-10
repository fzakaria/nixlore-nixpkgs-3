From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 08:49:24 +0000
Message-ID: <53733.rc246674893@nixpkgs.nixlore.dev>
In-Reply-To: <53733.patch.06339255ca07@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.patch.06339255ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246674893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    homepage = "http://github.com/markdrago/pgsanity";
> +    description = "PgSanity checks the syntax of Postgresql SQL files";
> +    longDescription = ''
> +      PgSanity checks the syntax of Postgresql SQL files by taking a file that has a list of bare SQL in it, making that file look like a C file with embedded SQL, run it through ecpg and let ecpg report on the syntax errors of the SQL.
> +    '';
> +    license = stdenv.lib.licenses.mit;

It's not a hard rule, but are there any reasons you don't want to take maintainership for this package?
