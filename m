From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.8 -> 1.12
Date: Fri, 31 Aug 2018 19:28:05 +0000
Message-ID: <45877.rc214454012@nixpkgs.nixlore.dev>
In-Reply-To: <45877.patch.a4f7bcfac3f8@nixpkgs.nixlore.dev>
References: <45877@nixpkgs.nixlore.dev> <45877.patch.a4f7bcfac3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45877#discussion_r214454012
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
> @@ -3,13 +3,13 @@
>  stdenv.mkDerivation rec {
>    name = "qbs-${version}";
>  
> -  version = "1.8";
> +  version = "1.12";
>  
>    src = fetchFromGitHub {
>      owner = "qt-labs";

Apparently the owner is now `qbs` since github.com/qt-labs/qts redirects to github.com/qts/qts.
