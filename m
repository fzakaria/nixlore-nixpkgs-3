From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add nixos test for radicale
Date: Tue, 21 Mar 2017 04:14:05 +0000
Message-ID: <22683.rc107069829@nixpkgs.nixlore.dev>
In-Reply-To: <22683.rc101714005@nixpkgs.nixlore.dev>
References: <22683@nixpkgs.nixlore.dev> <22683.rc101714005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22683#discussion_r107069829
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radicale/default.nix b/pkgs/servers/radicale/default.nix
> @@ -9,13 +9,7 @@ pythonPackages.buildPythonApplication rec {
>      sha256 = "1c5lv8qca21mndkx350wxv34qypqh6gb4rhzms4anr642clq3jg2";
>    };
>  
> -  propagatedBuildInputs = [
> -    pythonPackages.flup
> -    pythonPackages.ldap
> -    pythonPackages.sqlalchemy
> -  ];

Done.
