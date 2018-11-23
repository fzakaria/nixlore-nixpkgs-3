From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Batik package should expose its jars as executables
Date: Fri, 23 Nov 2018 02:10:39 +0000
Message-ID: <50932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50932
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current batik package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/batik/default.nix

Exposes several executable jars:

* `batik.jar`
* `batik-rasterizer.jar`
* `batik-slideshow.jar`
* `batik-squiggle.jar`
* `batik-svgpp.jar`
* `batik-ttf2svg.jar`

All of these can be exposed CLI executables directly similar to the plantuml package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50932
