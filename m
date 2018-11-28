From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 01:46:10 +0000
Message-ID: <51080.rc236914300@nixpkgs.nixlore.dev>
In-Reply-To: <51080.rc236901424@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.rc236901424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236914300
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astunparse/default.nix b/pkgs/development/python-modules/astunparse/default.nix
> @@ -1,14 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ six wheel ];
> +
> +  # tests not included with pypi release
> +  doCheck = false;
> +
>    meta = with stdenv.lib; {
>      description = "This is a factored out version of unparse found in the Python source distribution";

Fixed
