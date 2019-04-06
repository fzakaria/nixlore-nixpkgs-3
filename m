From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fffuu: init at unstable-2018-05-26
Date: Sat, 06 Apr 2019 02:30:40 +0000
Message-ID: <52588.rc272780494@nixpkgs.nixlore.dev>
In-Reply-To: <52588.rc246639021@nixpkgs.nixlore.dev>
References: <52588@nixpkgs.nixlore.dev> <52588.rc246639021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52588#discussion_r272780494
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fffuu/default.nix b/pkgs/tools/misc/fffuu/default.nix
> @@ -0,0 +1,47 @@
> +{ mkDerivation, haskellPackages, fetchFromGitHub, lib }:
> +
> +mkDerivation rec {
> +  pname = "fffuu";
> +  version = "unstable-2018-05-26";

[Nixpkgs manual package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming):
> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
