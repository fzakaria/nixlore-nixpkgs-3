From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xapian: init -> 1.4.8
Date: Sat, 08 Dec 2018 13:07:48 +0000
Message-ID: <49662.rc240004471@nixpkgs.nixlore.dev>
In-Reply-To: <49662.patch.f9debdad861a@nixpkgs.nixlore.dev>
References: <49662@nixpkgs.nixlore.dev> <49662.patch.f9debdad861a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49662#discussion_r240004471
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/bindings/python.nix b/pkgs/development/libraries/xapian/bindings/python.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildPythonPackage rec {
> +  name = "xapian-bindings-python-${version}";
> +  inherit (xapian) version;
> +
> +  src = fetchurl {
> +    url =
> +    "https://oligarchy.co.uk/xapian/${version}/xapian-bindings-${version}.tar.xz";

The newline shouldn't be needed here :)
