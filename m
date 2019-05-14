From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Tue, 14 May 2019 14:24:59 +0000
Message-ID: <61366.rc283826057@nixpkgs.nixlore.dev>
In-Reply-To: <61366.rc283492830@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev> <61366.rc283492830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#discussion_r283826057
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
> @@ -0,0 +1,235 @@
> +{ stdenv, fetchFromGitHub, fetchpatch, pkgconfig, qmake, qttools,
> +  qtmultimedia, qtx11extras, gnome3, gsettings-qt, dtkcore, dtkwidget,
> +  deepin-movie-reborn, jemalloc, ffmpegthumbnailer, poppler, taglib,
> +  libsecret, kcodecs, deepin-gettext-tools, dde-polkit-agent, deepin,
> +  qt5integration, gtk2, qtsvg, file, avfs, polkit, polkit-qt,

Fixed.
