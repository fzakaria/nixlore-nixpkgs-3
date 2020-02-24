From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livelossplot: init at v0.5.0
Date: Mon, 24 Feb 2020 19:59:13 +0000
Message-ID: <77281.rc383482984@nixpkgs.nixlore.dev>
In-Reply-To: <77281.rc383029415@nixpkgs.nixlore.dev>
References: <77281@nixpkgs.nixlore.dev> <77281.rc383029415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77281#discussion_r383482984
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livelossplot/default.nix b/pkgs/development/python-modules/livelossplot/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, matplotlib, notebook }:
> +
> +buildPythonPackage rec {
> +  pname = "livelossplot";
> +  version = "unstable-2019-10-28";

OK, switched to this tag.
