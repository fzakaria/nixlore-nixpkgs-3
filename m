From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Sun, 16 Jun 2019 08:07:51 +0000
Message-ID: <63007.rc294072781@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r294072781
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.9.16";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
> +  };
> +
> +  buildInputs = [ pytest ];

```suggestion
  checkInputs = [ pytest ];
```
