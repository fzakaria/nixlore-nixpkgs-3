From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex2html: init at 1.98
Date: Mon, 17 Oct 2016 15:05:18 +0000
Message-ID: <19627.rc83663683@nixpkgs.nixlore.dev>
In-Reply-To: <19627.patch.40bc398aa077@nixpkgs.nixlore.dev>
References: <19627@nixpkgs.nixlore.dev> <19627.patch.40bc398aa077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19627#discussion_r83663683
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bibtex2html/default.nix b/pkgs/tools/misc/bibtex2html/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchurl {
> +    url = http://www.lri.fr/~filliatr/ftp/bibtex2html/bibtex2html-1.98.tar.gz;
> +    sha256 = "1mh6hxmc9qv05hgjc11m2zh5mk9mk0kaqp59pny18ypqgfws09g9";
> +  };
> +
> +  buildInputs = [ ocaml findlib ];
> +

findlib is not necessary to build `bibtex2html`
