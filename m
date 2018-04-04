From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Wed, 04 Apr 2018 19:38:03 +0000
Message-ID: <37762.rc179259113@nixpkgs.nixlore.dev>
In-Reply-To: <37762.rc178758753@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev> <37762.rc178758753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#discussion_r179259113
X-GitHub-Login: ixxie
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

Hmm I have always been taking the latest revision instead of the tags; I'll keep an eye for it now. Should be fixed now.
