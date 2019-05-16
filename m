From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.pyqt5: 5.11.3 -> 5.12
Date: Thu, 16 May 2019 19:20:43 +0000
Message-ID: <56354.rc284860141@nixpkgs.nixlore.dev>
In-Reply-To: <56354.rc284753476@nixpkgs.nixlore.dev>
References: <56354@nixpkgs.nixlore.dev> <56354.rc284753476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56354#discussion_r284860141
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +in buildPythonPackage rec {
> +  pname = "pyqtwebengine";
> +  version = "5.12";
> +  format = "other";
> +
> +  src = fetchurl {
> +    url = "https://www.riverbankcomputing.com/static/Downloads/PyQtWebEngine/PyQtWebEngine_gpl-${version}.tar.gz";

 Hah, the lack of version in path, compounded by the availability of the new version, tripped me up.
