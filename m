From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 14:44:51 +0000
Message-ID: <34761.rc167245237@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167245237
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  # strictly requires 1.6.5 but nix has 1.6.6 only
> +  preConfigure = "sed -i 's/1.6.5/1.6.6/' requirements.txt";
> +
> +  propagatedBuildInputs = [ parse ];
> +
> +  meta = {
> +    description = "Get a BibTeX entry from an arXiv id number, using the arxiv.org API";
> +    homepage = http://nathangrigg.github.io/arxiv2bib/;

Wrong descripion and homepage.
