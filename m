From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymetno: init at 0.5.0
Date: Sun, 26 Jan 2020 18:42:13 +0000
Message-ID: <78132.rc371020749@nixpkgs.nixlore.dev>
In-Reply-To: <78132.rc368782315@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev> <78132.rc368782315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132#discussion_r371020749
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "PyMetno";
> +  version = "0.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "e532544495200210407e3d68f719c271435da6f3bfe696e708b1d5d603a21948";
> +  };

:(
