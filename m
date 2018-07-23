From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] solaar: add unreleased but supported master branch version
Date: Mon, 23 Jul 2018 02:15:12 +0000
Message-ID: <43991.rc204268341@nixpkgs.nixlore.dev>
In-Reply-To: <43991.patch.82c004063d4f@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev> <43991.patch.82c004063d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991#discussion_r204268341
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar-master/default.nix b/pkgs/applications/misc/solaar-master/default.nix
> @@ -0,0 +1,42 @@
> +{fetchFromGitHub, stdenv, gtk3, python34Packages, gobjectIntrospection}:
> +python34Packages.buildPythonApplication rec {
> +  name = "solaar-${version}";

the name part should be `solaar-unstable` and the version part should be the date, `YYYY-MM-DD`
https://nixos.org/nixpkgs/manual/#sec-package-naming
