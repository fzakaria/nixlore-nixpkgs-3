From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-devhelp: init at 1.0.1
Date: Mon, 21 Oct 2019 23:21:19 +0000
Message-ID: <71593.rc337281958@nixpkgs.nixlore.dev>
In-Reply-To: <71593.patch.1e43e7503680@nixpkgs.nixlore.dev>
References: <71593@nixpkgs.nixlore.dev> <71593.patch.1e43e7503680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71593#discussion_r337281958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6c64b077937330a9128a4da74586e8c2130262f014689b4b89e2d08ee7294a34";
> +  };
> +
> +  propagatedBuildInputs = [  ];

remove please 
```suggestion
```
