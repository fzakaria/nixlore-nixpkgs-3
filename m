From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Tue, 14 May 2019 17:44:38 +0000
Message-ID: <61348.rc283921662@nixpkgs.nixlore.dev>
In-Reply-To: <61348.patch.3d808802f52c@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.patch.3d808802f52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r283921662
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -16,14 +16,15 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "http://download.qt-project.org/official_releases/qtcreator/${baseVersion}/${version}/qt-creator-opensource-src-${version}.tar.xz";
> -    sha256 = "1k23i1qsw6d06sy7g0vd699rbvwv6vbw211fy0nn0705a5zndbxv";
> +    sha256 = "1a76jv1nl8fqgifk9pq5sdyrsq0ba9iwz5myz1898xhvaf91kvj6";

The updated hash should go into the commit that bumps the qtcreator version.
