From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Fri, 19 Jul 2019 07:00:46 +0000
Message-ID: <64962.rc305224371@nixpkgs.nixlore.dev>
In-Reply-To: <64962.patch.7481830f2445@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev> <64962.patch.7481830f2445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305224371
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.1.13";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15pyx8bdy6p5kjc0ldykzp0lwr3wqbhf16258yvlzfwm0hm3cvb9";
> +  };
> +
> +  buildInputs = [

wrong input type
