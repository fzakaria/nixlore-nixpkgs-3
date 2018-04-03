From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Tue, 03 Apr 2018 09:10:34 +0000
Message-ID: <37762.rc178758753@nixpkgs.nixlore.dev>
In-Reply-To: <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev> <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#discussion_r178758753
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "hdbscan";
> +  version = "0.8.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "scikit-learn-contrib";
> +    repo = "hdbscan";
> +    rev = "51fd5ed225d971daa7658d94814c8237a75a03e4";

That's not the revision for tag 0.8.12.
