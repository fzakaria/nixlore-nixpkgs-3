From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Sun, 12 Mar 2017 22:44:45 +0000
Message-ID: <23801.rc105571351@nixpkgs.nixlore.dev>
In-Reply-To: <23801@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105571351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-tools.nix b/pkgs/development/tools/pip-tools.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, buildPythonPackage, pythonPackages }:
> +buildPythonPackage rec {

I moved it out of pythonPackages, since it is not a library.
