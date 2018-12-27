From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: init at 0.11.0
Date: Thu, 27 Dec 2018 04:48:12 +0000
Message-ID: <52876.rc244082222@nixpkgs.nixlore.dev>
In-Reply-To: <52876.patch.17eb96dabda0@nixpkgs.nixlore.dev>
References: <52876@nixpkgs.nixlore.dev> <52876.patch.17eb96dabda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52876#discussion_r244082222
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidiff/default.nix b/pkgs/development/python-modules/unidiff/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "unidiff";
> +  version = "0.5.5";
> +
> +  src = fetchFromGitHub {

I'm seeing this distributed on PyPi https://pypi.org/project/unidiff/
