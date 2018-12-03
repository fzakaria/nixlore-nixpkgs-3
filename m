From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: fix and add extra KDE mirrors
Date: Mon, 03 Dec 2018 22:59:03 +0000
Message-ID: <51480.rc238471806@nixpkgs.nixlore.dev>
In-Reply-To: <51480.patch.20528fd1462f@nixpkgs.nixlore.dev>
References: <51480@nixpkgs.nixlore.dev> <51480.patch.20528fd1462f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51480#discussion_r238471806
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -70,13 +70,14 @@ rec {
> [...]
> -  # Mirrors of ftp://ftp.kde.org/pub/kde/.
> +  # Mirrors from https://download.kde.org/extra/download-mirrors.html
>    kde = [
> -    "http://download.kde.org/download.php?url="
> -    http://ftp.gwdg.de/pub/x11/kde/
> -    ftp://ftp.heanet.ie/mirrors/ftp.kde.org/
> -    ftp://ftp.kde.org/pub/kde/
> -    ftp://ftp.funet.fi/pub/mirrors/ftp.kde.org/pub/kde/

Swapped to HTTP, which is likely faster, and more likely to make it through firewalls.
