From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sun, 11 Feb 2018 09:29:28 +0000
Message-ID: <34416.rc167427679@nixpkgs.nixlore.dev>
In-Reply-To: <34416.rc167424145@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.rc167424145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r167427679
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libkkc/default.nix b/pkgs/tools/inputmethods/libkkc/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl
> +, vala, gobjectIntrospection, intltool, pythonPackages, python, glib

fixed
