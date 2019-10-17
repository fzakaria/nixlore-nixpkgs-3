From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Thu, 17 Oct 2019 19:37:01 +0000
Message-ID: <71263.rc336189636@nixpkgs.nixlore.dev>
In-Reply-To: <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.patch.53ebe031dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r336189636
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5977c6a876b179f8c86ecaf530cc24bf00baaad028c3350b502ee6949536188c";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  doCheck = false;

why?
