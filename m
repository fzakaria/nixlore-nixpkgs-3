From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: init at 0.26.2
Date: Wed, 25 Dec 2019 20:29:40 +0000
Message-ID: <73941.rc361336225@nixpkgs.nixlore.dev>
In-Reply-To: <73941.rc349901440@nixpkgs.nixlore.dev>
References: <73941@nixpkgs.nixlore.dev> <73941.rc349901440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73941#discussion_r361336225
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -0,0 +1,63 @@
> +{ lib, mkDerivation, fetchFromGitHub, fetchpatch
> +, python, ruby, qtbase, qtmultimedia, qttools, qtxmlpatterns
> +, which, perl, makeWrapper, fixDarwinDylibNames
> +}:
> +
> +mkDerivation rec {
> +  name = "klayout-${version}";

Did apply that.
