From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyditz: init at 0.10.3
Date: Fri, 17 May 2019 09:38:31 +0000
Message-ID: <49637.rc285050599@nixpkgs.nixlore.dev>
In-Reply-To: <49637.patch.6be384a7c5f6@nixpkgs.nixlore.dev>
References: <49637@nixpkgs.nixlore.dev> <49637.patch.6be384a7c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49637#discussion_r285050599
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pyditz/default.nix b/pkgs/applications/misc/pyditz/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, pythonPackages }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  name = "pyditz-${version}";

use pname instead of name
