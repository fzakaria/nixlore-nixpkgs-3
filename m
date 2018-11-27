From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Tue, 27 Nov 2018 01:16:06 +0000
Message-ID: <49409.rc236488718@nixpkgs.nixlore.dev>
In-Reply-To: <49409.patch.f5f7f1510dc1@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.patch.f5f7f1510dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236488718
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-of-yeti/default.nix b/pkgs/development/python-modules/nose-of-yeti/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, six, nose, fudge, should-dsl }:
> +
> +buildPythonPackage rec {
> +  pname = "noseOfYeti";

```suggestion
  pname = "nose-of-yeti";
```
