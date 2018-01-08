From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Mon, 08 Jan 2018 23:59:15 +0000
Message-ID: <33630.rc160287969@nixpkgs.nixlore.dev>
In-Reply-To: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev> <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#discussion_r160287969
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, qtbase, qttools, qmake, mesa, openssl, zlib }:
> +
> +stdenv.mkDerivation rec {
> +	name = "librepcb-unstable";
> +	version = "2017-12-29";
> +	src = fetchgit {
> +		url = "git://github.com/LibrePCB/LibrePCB";

use `fetchfromGitHub` instead
