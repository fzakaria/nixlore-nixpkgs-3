From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Thu, 02 May 2019 00:22:04 +0000
Message-ID: <60661.rc280261310@nixpkgs.nixlore.dev>
In-Reply-To: <60661.rc280252164@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev> <60661.rc280252164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280261310
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchFromGitHub, cairo, cmake, libxkbcommon
> +, pango, fribidi, harfbuzz, pcre, pkgconfig
> +, ncursesSupport ? true, ncurses ? null

Checked this and don't see the need for the `? null` though I could be wrong
