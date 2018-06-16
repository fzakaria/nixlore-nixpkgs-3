From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lice: init at 0.4
Date: Sat, 16 Jun 2018 22:11:13 +0000
Message-ID: <42108.rc195913254@nixpkgs.nixlore.dev>
In-Reply-To: <42108.rc195910765@nixpkgs.nixlore.dev>
References: <42108@nixpkgs.nixlore.dev> <42108.rc195910765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42108#discussion_r195913254
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, python3Packages }:
> +
> +python3Packages.buildPythonPackage rec {
> +
> +  package = "lice";
> +  version = "0.4";
> +  name = "${package}-${version}";

cargo-culted from a default.nix for personal project.  Will be fixed.
