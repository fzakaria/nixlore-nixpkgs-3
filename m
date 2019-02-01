From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papis: 0.6 -> 0.7.5
Date: Fri, 01 Feb 2019 12:10:29 +0000
Message-ID: <55009.rc253028899@nixpkgs.nixlore.dev>
In-Reply-To: <55009.rc252896637@nixpkgs.nixlore.dev>
References: <55009@nixpkgs.nixlore.dev> <55009.rc252896637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55009#discussion_r253028899
X-GitHub-Login: dotlambda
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

Looks like I forgot to add a comment.
