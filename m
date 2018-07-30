From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fluent-logger: init at 0.9.3
Date: Mon, 30 Jul 2018 17:26:36 +0000
Message-ID: <44236.rc206256079@nixpkgs.nixlore.dev>
In-Reply-To: <44236.patch.a32ba6651bdc@nixpkgs.nixlore.dev>
References: <44236@nixpkgs.nixlore.dev> <44236.patch.a32ba6651bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44236#discussion_r206256079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluent-logger/default.nix b/pkgs/development/python-modules/fluent-logger/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, buildPythonPackage, fetchPypi, msgpack }:
> +
> +buildPythonPackage rec {
> +    pname = "fluent-logger";
> +    version = "0.9.3";
> +    name = "${pname}-${version}";

Drop this line.
