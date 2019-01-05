From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 10:46:12 +0000
Message-ID: <53422.rc245474128@nixpkgs.nixlore.dev>
In-Reply-To: <53422.rc245456188@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.rc245456188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245474128
X-GitHub-Login: leenaars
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

It is the official headline of the upstream repository. I think they likely thought about it, and prefered this formulation. So for now I left this as-is.
