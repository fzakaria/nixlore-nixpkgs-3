From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 08:47:11 +0000
Message-ID: <84320.rc403669892@nixpkgs.nixlore.dev>
In-Reply-To: <84320.patch.9bc6ed124597@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev> <84320.patch.9bc6ed124597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#discussion_r403669892
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchurl }:
> +
> +buildPythonPackage rec {
> +  pname = "cheetah3";
> +  version = "3.2.4";
> +
> +  src = fetchurl {

fetchPypi

please read the Python section from the Nixpkgs manual
