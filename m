From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.16
Date: Mon, 19 Feb 2018 10:55:28 +0000
Message-ID: <35163.rc169042248@nixpkgs.nixlore.dev>
In-Reply-To: <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
References: <35163@nixpkgs.nixlore.dev> <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35163#discussion_r169042248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mackup/default.nix b/pkgs/tools/backup/mackup/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, fetchurl
> +, python2Packages
> +, stdenv
> +}:
> +
> +python2Packages.buildPythonApplication rec {
> +    name = "mackup-0.8.16";

`pname` and `version` instead
