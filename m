From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 21:47:16 +0000
Message-ID: <89034.rc431461640@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.343f68985420@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.343f68985420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431461640
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tls-parser/default.nix b/pkgs/development/python-modules/tls-parser/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, lib, fetchFromGitHub, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  name = "tls-parser";
> +  version = "1.2.1";

usually white space between version and src
```suggestion
  version = "1.2.1";
  
```
