From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Thu, 02 May 2019 00:25:42 +0000
Message-ID: <60661.rc280261825@nixpkgs.nixlore.dev>
In-Reply-To: <60661.rc280252164@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev> <60661.rc280252164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280261825
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchFromGitHub, cairo, cmake, libxkbcommon
> +, pango, fribidi, harfbuzz, pcre, pkgconfig
> +, ncursesSupport ? true, ncurses ? null

my first comment was aimed at the `? null` bit and not the `ncursesSupport` bit if that wasn't clear as I'm not sure what you mean
