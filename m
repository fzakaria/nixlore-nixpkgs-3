From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 24 Jan 2019 09:30:03 +0000
Message-ID: <54530.rc250523328@nixpkgs.nixlore.dev>
In-Reply-To: <54530.patch.3c3ac19c43ef@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev> <54530.patch.3c3ac19c43ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#discussion_r250523328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +with python3Packages;
> +buildPythonApplication rec {
> +  pname = "dvc";
> +  version = "0.24.0";
> +
> +  src = fetchFromGitHub {

Add a comment that there's only a wheel on PyPI.
