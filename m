From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Wed, 04 Mar 2020 16:57:36 +0000
Message-ID: <80812.rc387801987@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc387343391@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc387343391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387801987
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -125,15 +120,15 @@ stdenv.mkDerivation rec {
>      ++ optionals (!enableClient) [ "--disable-client" ]
>      ++ optionals (!enableDatafiles) [ "--disable-datafiles" ]
>      ++ optionals (enableOpenconnect) [
> -      "--enable-openconnect=builtin"

:+1: .
