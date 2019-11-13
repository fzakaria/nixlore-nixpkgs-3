From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dictances: init at 1.5.0
Date: Wed, 13 Nov 2019 22:21:00 +0000
Message-ID: <73079.rc346034092@nixpkgs.nixlore.dev>
In-Reply-To: <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
References: <73079@nixpkgs.nixlore.dev> <73079.patch.071766c0ffbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73079#discussion_r346034092
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictances/default.nix b/pkgs/development/python-modules/dictances/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1xc89j6n5j9i8jk6qv2y87wcny3aq5g06w26b91z1ycm8mkyayzy";
> +  };
> +
> +  # Missing some nixpkgs
> +  doCheck = false;

I would still like to see some tests, they are really important to demonstrate that a package isn't broken when it's dependencies get bumped.... although I guess this package doesn't really have any direct dependencies :)

Still would be nice :D
