From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 23:26:08 +0000
Message-ID: <53599.rc245832858@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.33f486f456ab@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.33f486f456ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245832858
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.5.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hjfzlb6y694pkadygcaq1n63di97pxgq2zpc74in1axc5166l6n";
> +  };
> +
> +  propagatedBuildInputs = [

getting this for `pythonPackages.tomlkit`
```
Could not find a version that satisfies the requirement functools32<4.0.0,>=3.2.3; python_version >= "2.7" and python_version < "2.8" (from tomlkit==0.5.3) (from versions: )
```
