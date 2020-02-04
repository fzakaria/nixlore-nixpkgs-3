From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: add wrapQtAppsHook
Date: Tue, 04 Feb 2020 10:14:32 +0000
Message-ID: <79166.rc374582093@nixpkgs.nixlore.dev>
In-Reply-To: <79166.rc374259395@nixpkgs.nixlore.dev>
References: <79166@nixpkgs.nixlore.dev> <79166.rc374259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79166#discussion_r374582093
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -38,6 +35,7 @@ mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      makeWrapper
> +    wrapQtAppsHook

Sure!
