From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Sat, 12 May 2018 08:21:33 +0000
Message-ID: <40395.rc187767846@nixpkgs.nixlore.dev>
In-Reply-To: <40395.patch.972323648346@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev> <40395.patch.972323648346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#discussion_r187767846
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibmquantumexperience/default.nix b/pkgs/development/python-modules/ibmquantumexperience/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.9.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "480cce2ca285368432b7d00b9cd702a4f8a1c9d69914ba6f65e08099e151e407";
> +  };
> +
> +  buildInputs = [

`propagatedBuildInputs`
