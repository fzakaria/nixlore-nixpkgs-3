From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sat, 08 Dec 2018 16:12:05 +0000
Message-ID: <51731.rc240008895@nixpkgs.nixlore.dev>
In-Reply-To: <51731.rc240008673@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.rc240008673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240008895
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "113ee01aa4fbfd322d4816e5704c0187ffcf6a047ea012a66d305f250ab485db";
> +  };
> +
> +  # no tests included in PyPI tarball
> +  doCheck = false;

I see you had the same idea as I. :smiley:
