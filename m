From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SleepyHead: use qt5.makeDerivation and fix for Darwin
Date: Sun, 24 May 2020 21:51:36 +0000
Message-ID: <88806.rc429678629@nixpkgs.nixlore.dev>
In-Reply-To: <88806.rc429669756@nixpkgs.nixlore.dev>
References: <88806@nixpkgs.nixlore.dev> <88806.rc429669756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88806#discussion_r429678629
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
> @@ -1,9 +1,9 @@
> -{ stdenv, fetchgit, qt5, zlib, libGLU, libX11 }:
> +{ stdenv, fetchgit, qt5, zlib, libGLU, libX11, wrapQtAppsHook }:

Used and tested your suggestion on Darwin
