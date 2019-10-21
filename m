From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-htmlhelp: init at 1.0.2
Date: Mon, 21 Oct 2019 23:21:50 +0000
Message-ID: <71594.rc337282065@nixpkgs.nixlore.dev>
In-Reply-To: <71594.patch.eb6b083d0db5@nixpkgs.nixlore.dev>
References: <71594@nixpkgs.nixlore.dev> <71594.patch.eb6b083d0db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71594#discussion_r337282065
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4670f99f8951bd78cd4ad2ab962f798f5618b17675c35c5ac3b2132a14ea8422";
> +  };
> +
> +  propagatedBuildInputs = [  ];

remove
```suggestion
```
