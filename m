From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:34:54 +0000
Message-ID: <50328.rc238785782@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.a00aa731c1b5@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.a00aa731c1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238785782
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "45ab41c90bfb8dd676e83179be3088b3f2d64b613e3b590187163dd941c22d4c";
> +  };
> +  checkInputs = [ pytest flexmock mock python-dateutil pytz ];
> +  buildInputs = [ six sqlalchemy ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/kvesteri/sqlalchemy-utils;
> +    description = "Various utility functions and datatypes for SQLAlchemy.";

```suggestion
    description = "Various utility functions and datatypes for SQLAlchemy";
```
