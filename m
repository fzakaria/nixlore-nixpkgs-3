From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Fri, 21 Dec 2018 18:58:01 +0000
Message-ID: <52637.rc243664790@nixpkgs.nixlore.dev>
In-Reply-To: <52637.patch.7f950224a6a2@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.patch.7f950224a6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r243664790
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1mxv7yy35657mfxx9xhbzihh10m5lb29fmscfh9q455zd4ikr032";
> +  };
> +
> +  propagatedBuildInputs = [ jinja2 docopt easywatch ];
> +
> +  meta = with lib; {
> +    description = "A library and cli tool that makes it easy to build static sites using Jinja2";

Would there ever be a case where people would only be interested in the cli tool exclusively?
