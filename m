From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-devops: init at 5.0.0b8
Date: Sun, 16 Jun 2019 08:27:38 +0000
Message-ID: <63187.rc294073464@nixpkgs.nixlore.dev>
In-Reply-To: <63187.rc294070587@nixpkgs.nixlore.dev>
References: <63187@nixpkgs.nixlore.dev> <63187.rc294070587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63187#discussion_r294073464
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-devops/default.nix b/pkgs/development/python-modules/azure-devops/default.nix
> @@ -0,0 +1,29 @@
> +{ buildPythonPackage
> +, lib
> +, fetchPypi
> +, msrest
> +}:
> +
> +buildPythonPackage rec {
> +  version = "5.0.0b8";

That's fair, this package isn't needed by azure-cli, so I'm okay with skipping it until a stable release.
