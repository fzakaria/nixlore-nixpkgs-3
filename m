From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.12: Add patches for QTBUG-73459 and QTBUG-69077
Date: Sun, 15 Sep 2019 14:41:20 +0000
Message-ID: <68351.rc324466321@nixpkgs.nixlore.dev>
In-Reply-To: <68351.patch.94af997d400f@nixpkgs.nixlore.dev>
References: <68351@nixpkgs.nixlore.dev> <68351.patch.94af997d400f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68351#discussion_r324466321
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -53,6 +53,7 @@ let
>      qtbase = [
>        ./qtbase.patch
>        ./qtbase-fixguicmake.patch
> +      ./qtbase-trayicons.patch

Could you please add a comment here and below that these patches can be removed after Qt 5.12.4?
