From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Mon, 06 Jan 2020 22:35:51 +0000
Message-ID: <76962.rc363516039@nixpkgs.nixlore.dev>
In-Reply-To: <76962.rc363472470@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev> <76962.rc363472470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#discussion_r363516039
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3d4605af344527da0e4f9f504fad7ddbebda35322c566a6c72e28edb1ff31217";
> +  };
> +
> +  # Are there no tests?
> +  doCheck = false;

Cool thanks, I changed this to use nose tests like that, and tests seem to be passing.
