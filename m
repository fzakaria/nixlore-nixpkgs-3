From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpfshell: init at 0.8.1
Date: Sun, 20 Aug 2017 20:27:00 +0000
Message-ID: <28384.rc134125474@nixpkgs.nixlore.dev>
In-Reply-To: <28384.patch.3cb227292916@nixpkgs.nixlore.dev>
References: <28384@nixpkgs.nixlore.dev> <28384.patch.3cb227292916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28384#discussion_r134125474
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mpfshell/default.nix b/pkgs/development/tools/mpfshell/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonPackage rec {
> +  name = "mpfshell";

The version string needs to be part of `name`.
