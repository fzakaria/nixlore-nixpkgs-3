From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dj-static: init at 0.0.6
Date: Sun, 04 Dec 2022 20:25:41 +0000
Message-ID: <64527.rc1039025237@nixpkgs.nixlore.dev>
In-Reply-To: <64527.rc1038740855@nixpkgs.nixlore.dev>
References: <64527@nixpkgs.nixlore.dev> <64527.rc1038740855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64527#discussion_r1039025237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/static3/default.nix b/pkgs/development/python-modules/static3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "static3";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rmohr";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

Neither is fine
