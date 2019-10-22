From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.jsonlines: init at 1.2.0
Date: Tue, 22 Oct 2019 21:26:07 +0000
Message-ID: <71705.rc337758303@nixpkgs.nixlore.dev>
In-Reply-To: <71705.patch.415ebe865074@nixpkgs.nixlore.dev>
References: <71705@nixpkgs.nixlore.dev> <71705.patch.415ebe865074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71705#discussion_r337758303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonlines/default.nix b/pkgs/development/python-modules/jsonlines/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1f8zsqy8p9a41gqg2a5x7sppc5qhhq7gw58id2aigb270yxzs7jw";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  checkInputs = [ tox flake8 pep8-naming pytest pytestcov pytestpep8 ];

```suggestion
  checkInputs = [ flake8 pep8-naming pytest pytestcov pytestpep8 ];
```
