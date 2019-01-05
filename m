From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 00:33:11 +0000
Message-ID: <53422.rc245456188@nixpkgs.nixlore.dev>
In-Reply-To: <53422.patch.c12d764a950d@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.patch.c12d764a950d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245456188
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dockerfile-parse/default.nix b/pkgs/development/python-modules/dockerfile-parse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [ six ] ;
> +
> +  checkInputs = [ pytestcov pytest ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python library for parsing Dockerfile files";

```suggestion
    description = "Python library for parsing Dockerfiles;
```

That reads kind of strange with `dockerfile files`.
