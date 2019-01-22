From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Tue, 22 Jan 2019 01:12:06 +0000
Message-ID: <54404.rc249614372@nixpkgs.nixlore.dev>
In-Reply-To: <54404.rc249394001@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev> <54404.rc249394001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#discussion_r249614372
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asciimatics/default.nix b/pkgs/development/python-modules/asciimatics/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "ccfc28a04ae39fa6f73bbf8a45cef99476df3fefafb451f67598453921c1d4ce";
> +  };
> +
> +  buildInputs = [
> +    setuptools_scm

Done.
