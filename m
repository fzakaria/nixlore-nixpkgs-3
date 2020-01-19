From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 20:57:07 +0000
Message-ID: <78011.rc368322135@nixpkgs.nixlore.dev>
In-Reply-To: <78011.patch.c2aef5989d3d@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev> <78011.patch.c2aef5989d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#discussion_r368322135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexauth/default.nix b/pkgs/development/python-modules/plexauth/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "python-plexauth";
> +    rev = "v${version}";
> +    sha256 = "1wbrn22iywl4ccz64r3w3f17k0r7vi2cqkqd2mrdkx5xqhscn9hz";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  doCheck = true;

default for buildPythonPackage
```suggestion
```
