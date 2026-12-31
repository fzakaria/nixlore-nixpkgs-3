From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librelane: 3.0.17 -> 3.1.1
Date: Thu, 31 Dec 2026 11:05:55 +0000
Message-ID: <609431.rc5108563101@nixpkgs.nixlore.dev>
In-Reply-To: <609431.patch.1c15efadbb3b@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev> <609431.patch.1c15efadbb3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431#discussion_r5108563101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231110555.7ALkCrPaPtpnJ683dkF-HlttIPWnGqFUE1Gbt_jWrd0@z>

> diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "minitcl";
> +  version = "9.1.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Use `fetchFromGitHub` please
