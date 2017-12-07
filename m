From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pymc3: init at 3.2
Date: Thu, 07 Dec 2017 16:47:49 +0000
Message-ID: <32416.rc155577095@nixpkgs.nixlore.dev>
In-Reply-To: <32416.r81919468@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev> <32416.r81919468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416#discussion_r155577095
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patsy/default.nix b/pkgs/development/python-modules/patsy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.4.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/pydata/patsy/archive/v${version}.zip";
> +    sha256 = "1wkjd71rx1akfrk6iimi4zm783gagxmkxm3ppjyr2c98asni009c";
> +  };
> +
> +  buildInputs = [ nose ];

checkInputs
