From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 08 May 2020 16:30:48 +0000
Message-ID: <70754.rc422241534@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.d6c2235cf4df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r422241534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitLab, pkgconfig, qmake, accounts-qt, qttools, signond, qtdeclarative, qtbase }:
> +
> +stdenv.mkDerivation rec {

Please read https://nixos.org/nixpkgs/manual/#sec-language-qt on Qt packages in nix
```suggestion
mkDerivation rec {
```
