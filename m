From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: init at 0.16.0.
Date: Wed, 07 Dec 2016 11:40:09 +0000
Message-ID: <20970.rc91276187@nixpkgs.nixlore.dev>
In-Reply-To: <20970.patch.f2aa15ed4724@nixpkgs.nixlore.dev>
References: <20970@nixpkgs.nixlore.dev> <20970.patch.f2aa15ed4724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20970#discussion_r91276187
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16579,6 +16579,38 @@ in {
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/m/mkdocs/${name}.tar.gz";
> +      sha256 = "ab674a1545713af8e2542f3732aa1cc84a233ac008aa1cab81ebab7b7a56bdf7";
> +    };
> +    propagatedBuildInputs = with self; [ pyyaml markdown click livereload pyramid_jinja2 ];
> +    buildInputs = [ ];
> +    meta = with pkgs.stdenv.lib; {
> +      description = "Project documentation with Markdown.";

no point here
