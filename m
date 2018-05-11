From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Fri, 11 May 2018 14:43:34 +0000
Message-ID: <40191.rc187635805@nixpkgs.nixlore.dev>
In-Reply-To: <40191.patch.46fa7ab68633@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev> <40191.patch.46fa7ab68633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#discussion_r187635805
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outcome/default.nix b/pkgs/development/python-modules/outcome/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0cqwakzigw0602dxlb7c1882jwr8hn5nrxk1l8iwlmzc9whh48wn";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ attrs ];
> +  doCheck = false;

add a comment why
