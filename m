From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 15:25:54 +0000
Message-ID: <51080.rc236712634@nixpkgs.nixlore.dev>
In-Reply-To: <51080.patch.a6dc1123e0a6@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.patch.a6dc1123e0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236712634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hopcroftkarp/default.nix b/pkgs/development/python-modules/hopcroftkarp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.2.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "cc6fc7ad348bbe5c9451f8116845c46ae26290c92b2dd14690aae2d55ba5e3a6";
> +  };
> +
> +  # tests fail due to bad package name

This means?
