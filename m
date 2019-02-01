From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papis: 0.6 -> 0.7.5
Date: Fri, 01 Feb 2019 00:30:18 +0000
Message-ID: <55009.rc252896637@nixpkgs.nixlore.dev>
In-Reply-To: <55009.patch.902809eac682@nixpkgs.nixlore.dev>
References: <55009@nixpkgs.nixlore.dev> <55009.patch.902809eac682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55009#discussion_r252896637
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filetype/default.nix b/pkgs/development/python-modules/filetype/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, python
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "filetype";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {

while I personnally have no complaint with this, I am often asked when upstreaming packages why I didn't use fetchPypi.
