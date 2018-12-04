From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:33:14 +0000
Message-ID: <50328.rc238785152@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.a00aa731c1b5@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.a00aa731c1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238785152
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, flexmock
> +, mock
> +, python-dateutil
> +, pytz
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "SQLAlchemy-Utils";

I think we're normalizing pname now so this should be
```suggestion
  pname = "sqlalchemy-utils";
```
