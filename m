From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-serializinghtml: init at 1.1.3
Date: Mon, 21 Oct 2019 23:23:12 +0000
Message-ID: <71599.rc337282410@nixpkgs.nixlore.dev>
In-Reply-To: <71599.patch.824eb29f7341@nixpkgs.nixlore.dev>
References: <71599@nixpkgs.nixlore.dev> <71599.patch.824eb29f7341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71599#discussion_r337282410
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix b/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.1.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c0efb33f8052c04fd7a26c0a07f1678e8512e0faec19f4aa8f2473a8b81d5227";
> +  };
> +
> +  propagatedBuildInputs = [  ];

```suggestion
```
