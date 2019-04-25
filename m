From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.serversyncstorage: disable if cornice.version != 0.17
Date: Thu, 25 Apr 2019 09:49:50 +0000
Message-ID: <59884.rc278476669@nixpkgs.nixlore.dev>
In-Reply-To: <59884.patch.dbc51f436d0a@nixpkgs.nixlore.dev>
References: <59884@nixpkgs.nixlore.dev> <59884.patch.dbc51f436d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59884#discussion_r278476669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serversyncstorage/default.nix b/pkgs/development/python-modules/serversyncstorage/default.nix
> @@ -22,7 +22,6 @@
>  buildPythonPackage rec {
>    pname = "serversyncstorage";
>    version = "1.6.14";
> -  disabled = !isPy27;

This line shouldn't be removed.
