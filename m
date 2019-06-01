From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.applicationinsights: init at 0.11.9
Date: Sat, 01 Jun 2019 01:10:08 +0000
Message-ID: <62163.rc289586198@nixpkgs.nixlore.dev>
In-Reply-To: <62163.patch.81693c5675d5@nixpkgs.nixlore.dev>
References: <62163@nixpkgs.nixlore.dev> <62163.patch.81693c5675d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62163#discussion_r289586198
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/applicationinsights/default.nix b/pkgs/development/python-modules/applicationinsights/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1hyjdv6xnswgqvip8y164piwfach9hjkbp7vc2qzhd7amjpim89h";
> +  };
> +
> +  propagatedBuildInputs = [ portalocker ];
> +
> +  meta = with stdenv.lib; {
> +    description = "This project extends the Application Insights API surface to support Python.";

```suggestion
    description = "This project extends the Application Insights API surface to support Python";
```
