From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:35:49 +0000
Message-ID: <550761.rc3743805780@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.68591b67b389@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.68591b67b389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743805780
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809123549.5vnklWpvnxZx4181VFZEDd1ytgkt9gSJNwDWq_CLSk8@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
> @@ -1,9 +1,8 @@
>  {
>    qtModule,
> -  lib,
> -  stdenv,

I'd put this removal too in a separate commit, to reduce noise.
