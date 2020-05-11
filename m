From: "konstantinous" <konstantinous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Mon, 11 May 2020 16:00:20 +0000
Message-ID: <70754.rc423146412@nixpkgs.nixlore.dev>
In-Reply-To: <70754.rc422241534@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.rc422241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r423146412
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitLab, pkgconfig, qmake, accounts-qt, qttools, signond, qtdeclarative, qtbase }:
> +
> +stdenv.mkDerivation rec {

Done.
