From: "mgeisler" <mgeisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Fri, 24 Aug 2018 14:33:18 +0000
Message-ID: <45497.rc212648416@nixpkgs.nixlore.dev>
In-Reply-To: <45497.rc212547107@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.rc212547107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212648416
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pex/default.nix b/pkgs/development/tools/pex/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, python3Packages }:
> +with python3Packages; buildPythonApplication rec {
> +    name = "${pname}-${version}";

Okay, thanks -- is it computed automatically from `pname` and `version`?
