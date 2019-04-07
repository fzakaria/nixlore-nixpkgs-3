From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.chevron: init at 0.13.1
Date: Sun, 07 Apr 2019 05:47:52 +0000
Message-ID: <59088.rc272818733@nixpkgs.nixlore.dev>
In-Reply-To: <59088.rc272817257@nixpkgs.nixlore.dev>
References: <59088@nixpkgs.nixlore.dev> <59088.rc272817257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59088#discussion_r272818733
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "chevron";
> +  version = "0.13.1";
> +
> +  src = fetchPypi {

Fixed in cd688755f84ee4c9da816d2144a7d1eeb901086f.

Tests ran successfully.
