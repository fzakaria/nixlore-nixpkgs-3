From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: init at 1.12.0
Date: Sat, 19 May 2018 09:16:32 +0000
Message-ID: <40757.rc189429814@nixpkgs.nixlore.dev>
In-Reply-To: <40757.patch.9e9810378207@nixpkgs.nixlore.dev>
References: <40757@nixpkgs.nixlore.dev> <40757.patch.9e9810378207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40757#discussion_r189429814
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynmea2/default.nix b/pkgs/development/python-modules/pynmea2/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, buildPythonPackage, fetchPypi }:

`stdenv` is not used
