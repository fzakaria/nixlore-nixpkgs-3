From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 20:57:19 +0000
Message-ID: <78011.rc368322150@nixpkgs.nixlore.dev>
In-Reply-To: <78011.patch.b43ea90e704a@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev> <78011.patch.b43ea90e704a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#discussion_r368322150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexwebsocket/default.nix b/pkgs/development/python-modules/plexwebsocket/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "python-plexwebsocket";
> +    rev = "v${version}";
> +    sha256 = "1sy9khxksimcmdvghg1ksk65mkiihjvhi7m7ms2kzmy7mrg3s3i7";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  doCheck = true;

default for buildPythonPackage
```suggestion
```
