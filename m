From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 16:37:30 +0000
Message-ID: <61253.rc401753695@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc396121009@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc396121009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401753695
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorpack/default.nix b/pkgs/development/python-modules/tensorpack/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "bc6566c12471a0f9c0a79acc3d045595b1943af8e423c5b843986b73bfe5425f";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +
> +  doCheck=false;

tests now run
