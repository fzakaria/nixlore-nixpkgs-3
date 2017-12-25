From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! fixup! vdirsyncer: 0.16.3 -> 0.17.0a1
Date: Mon, 25 Dec 2017 14:23:04 +0000
Message-ID: <33052.patch.adc045e5bb45@nixpkgs.nixlore.dev>
In-Reply-To: <33052@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052/commits/adc045e5bb457b78cd620058caff567545946932
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vdirsyncer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
index d1a3a8beb37f..9c7ebc47274d 100644
--- a/pkgs/tools/misc/vdirsyncer/default.nix
+++ b/pkgs/tools/misc/vdirsyncer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python3Packages, glibcLocales, pkgs, rust, cargo }:
+{ stdenv, fetchurl, python3Packages, glibcLocales, rustc, cargo }:
 
 # Packaging documentation at:
 # https://github.com/untitaker/vdirsyncer/blob/master/docs/packaging.rst
