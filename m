From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Thu, 27 Dec 2018 15:00:51 +0000
Message-ID: <52637.rc244168660@nixpkgs.nixlore.dev>
In-Reply-To: <52637.rc243664790@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.rc243664790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r244168660
X-GitHub-Login: fgaz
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

But hat's the case for other python packages too. For example I have `pythonPackages.mpsyt` in my system packages
