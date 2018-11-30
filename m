From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix 4 broken builds in python-unstable
Date: Fri, 30 Nov 2018 16:42:18 +0000
Message-ID: <51279.rc237924545@nixpkgs.nixlore.dev>
In-Reply-To: <51279.patch.74b7ddc3a944@nixpkgs.nixlore.dev>
References: <51279@nixpkgs.nixlore.dev> <51279.patch.74b7ddc3a944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51279#discussion_r237924545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -16,6 +16,7 @@
>  buildPythonPackage rec {
>    pname = "gidgethub";
>    version = "3.0.0";
> +  format = "flit";

the tarball comes with a setup.py, so that should work?
