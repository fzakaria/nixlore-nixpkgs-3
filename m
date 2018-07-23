From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] solaar: add unreleased but supported master branch version
Date: Mon, 23 Jul 2018 13:47:00 +0000
Message-ID: <43991.rc204406447@nixpkgs.nixlore.dev>
In-Reply-To: <43991.rc204268341@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev> <43991.rc204268341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991#discussion_r204406447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar-master/default.nix b/pkgs/applications/misc/solaar-master/default.nix
> @@ -0,0 +1,42 @@
> +{fetchFromGitHub, stdenv, gtk3, python34Packages, gobjectIntrospection}:
> +python34Packages.buildPythonApplication rec {
> +  name = "solaar-${version}";

Given the age of the current release it might be better to upgrade the current stable package to master rather maintaining two packages.
