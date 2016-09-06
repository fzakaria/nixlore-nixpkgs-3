From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix dependencies on OSX
Date: Tue, 06 Sep 2016 06:51:33 +0000
Message-ID: <18278.c244864426@nixpkgs.nixlore.dev>
In-Reply-To: <18278@nixpkgs.nixlore.dev>
References: <18278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18278#issuecomment-244864426
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what schemas you talk about. This is the output I get:
```
% fontforge                              
Copyright (c) 2000-2014 by George Williams. See AUTHORS for Contributors.
 License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
 with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
 Based on sources from 20:20 UTC  4-Sep-2016-ML-D.
 Based on source from git with hash: 
no xdefs_filename!
TESTING: getPixmapDir:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/share/fontforge/pixmaps
TESTING: getShareDir:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/share/fontforge
TESTING: GResourceProgramDir:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/bin
trying default theme:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/share/fontforge/pixmaps/resources
fontforge.hasUserInterface!
PyFF_onAppClosing() cnt:1
Fontconfig error: Cannot load default config file
```
```
% fontforge Comic\ Sans\ MS.ttf
Copyright (c) 2000-2014 by George Williams. See AUTHORS for Contributors.
 License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
 with many parts BSD <http://fontforge.org/license.html>. Please read LICENSE.
 Based on sources from 20:20 UTC  4-Sep-2016-ML-D.
 Based on source from git with hash: 
no xdefs_filename!
TESTING: getPixmapDir:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/share/fontforge/pixmaps
TESTING: getShareDir:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/share/fontforge
TESTING: GResourceProgramDir:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/bin
trying default theme:/nix/store/m21dy2qk3ymf2yhzmf0gn5svk67schk3-fontforge-20160404/share/fontforge/pixmaps/resources
fontforge.hasUserInterface!
PyFF_onAppClosing() cnt:1
Fontconfig error: Cannot load default config file
else argv[i]:Comic Sans MS.ttf
SplineFontPieceMeal() going unhinted...
```
