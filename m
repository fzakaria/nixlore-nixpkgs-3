From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Mon, 12 Feb 2018 19:29:50 +0000
Message-ID: <34900.rc167661470@nixpkgs.nixlore.dev>
In-Reply-To: <34900.rc167659852@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev> <34900.rc167659852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#discussion_r167661470
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yokadi/default.nix b/pkgs/applications/misc/yokadi/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, buildPythonApplication, dateutil,
> +  sqlalchemy, setproctitle, icalendar, pycrypto }:
> +
> +buildPythonApplication rec {
> +  pname = "yokadi-${version}";

(Don't forget to fix `fetchurl` after this change.)
