From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Sun, 26 Apr 2020 22:36:13 +0000
Message-ID: <86078.rc415417120@nixpkgs.nixlore.dev>
In-Reply-To: <86078.patch.2909c091a46f@nixpkgs.nixlore.dev>
References: <86078@nixpkgs.nixlore.dev> <86078.patch.2909c091a46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078#discussion_r415417120
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
> @@ -15,21 +15,20 @@ stdenv.mkDerivation rec {
>    ldLibraryPath = lib.makeLibraryPath [
>        stdenv.cc.cc.lib
>        qtbase
> -      qtmultimedia
>        qtscript
> -      qtsensors
> +      qtwebengine

Any chance this already works without qtwebkit?
