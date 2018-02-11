From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sun, 11 Feb 2018 07:51:47 +0000
Message-ID: <34416.rc167424145@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.5e95787de90d@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.5e95787de90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r167424145
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libkkc/default.nix b/pkgs/tools/inputmethods/libkkc/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl
> +, vala, gobjectIntrospection, intltool, pythonPackages, python, glib

either pythonPackages or python
