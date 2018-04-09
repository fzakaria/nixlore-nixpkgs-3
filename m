From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 09 Apr 2018 16:48:11 +0000
Message-ID: <38653.rc180159276@nixpkgs.nixlore.dev>
In-Reply-To: <38653@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#discussion_r180159276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jose-cryptodome/default.nix b/pkgs/development/python-modules/python-jose-cryptodome/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, cryptography, ecdsa, future, pycryptodome_3_3, six }:
> +
> +buildPythonPackage rec {
> +  pname = "python-jose-cryptodome";

Also why did you add another `python-jose`?
