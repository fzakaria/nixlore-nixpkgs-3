From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electron cash update
Date: Thu, 14 Mar 2019 10:25:45 +0000
Message-ID: <57594.rc265502875@nixpkgs.nixlore.dev>
In-Reply-To: <57594.patch.9b9f4d90059a@nixpkgs.nixlore.dev>
References: <57594@nixpkgs.nixlore.dev> <57594.patch.9b9f4d90059a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57594#discussion_r265502875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qdarkstyle/default.nix b/pkgs/development/python-modules/qdarkstyle/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchPypi, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  pname = "QDarkStyle";

```suggestion
  pname = "qdarkstyle";
```
The line should instead be put inside `fetchPypi`.
