From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 21:50:01 +0000
Message-ID: <89034.rc431462935@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9ec1297d8a54@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9ec1297d8a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431462935
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, callPackage, fetchPypi, fetchFromGitHub, buildPythonPackage, nassl, cryptography, cryptography_vectors, typing-extensions, faker }:
> +buildPythonPackage rec {
> +  name = "sslyze";
> +  version = "3.0.4";

```suggestion
  version = "3.0.4";

```
