From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-fulltoc: init at 1.2.0
Date: Fri, 29 Nov 2019 21:36:16 +0000
Message-ID: <74346.rc352247409@nixpkgs.nixlore.dev>
In-Reply-To: <74346.rc351589417@nixpkgs.nixlore.dev>
References: <74346@nixpkgs.nixlore.dev> <74346.rc351589417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74346#discussion_r352247409
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [ sphinx ];
> +
> +  # There are no unit tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Include a full table of contents in your Sphinx HTML sidebar";
> +    homepage = http://sphinxcontrib-fulltoc.readthedocs.org/;

Fixed.
