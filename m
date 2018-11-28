From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 00:39:37 +0000
Message-ID: <51080.rc236902691@nixpkgs.nixlore.dev>
In-Reply-To: <51080.patch.0b7522d0f66c@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.patch.0b7522d0f66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236902691
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/perf/default.nix b/pkgs/development/python-modules/perf/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "1.5.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5aae76e58bd3edd0c50adcc7c16926ebb9ed8c0e5058b435a30d58c6bb0394a8";
> +  };
> +
> +

```suggestion
```
extra newline
