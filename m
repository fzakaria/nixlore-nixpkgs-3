From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.datasette: init at 0.27
Date: Wed, 08 May 2019 11:43:40 +0000
Message-ID: <61085.rc282028831@nixpkgs.nixlore.dev>
In-Reply-To: <61085.rc281907381@nixpkgs.nixlore.dev>
References: <61085@nixpkgs.nixlore.dev> <61085.rc281907381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61085#discussion_r282028831
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "datasette";
> +  version = "0.27";
> +
> +  src = fetchFromGitHub {
> +    owner = "simonw";
> +    repo = "datasette";
> +    rev = "0.27";

fixed
