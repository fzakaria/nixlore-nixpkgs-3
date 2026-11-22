From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] qbs: 3.4.0 -> 3.4.1
Date: Sun, 22 Nov 2026 08:01:40 +0000
Message-ID: <591631.patch.b834c2365f64@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/b834c2365f646a4cb6e039a349a055c711b9c253
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbs/package.nix b/pkgs/by-name/qb/qbs/package.nix
index 10d130b876f8..465555931bef 100644
--- a/pkgs/by-name/qb/qbs/package.nix
+++ b/pkgs/by-name/qb/qbs/package.nix
@@ -9,12 +9,12 @@
 stdenv.mkDerivation rec {
   pname = "qbs";
 
-  version = "3.4.0";
+  version = "3.4.1";
 
   src = fetchgit {
     url = "https://code.qt.io/qbs/qbs.git";
     tag = "v${version}";
-    sha256 = "sha256-UNwKu1Z9Z6JsV0l/zayzHSyY1A/oBOJ18i2rxPlsUf0=";
+    sha256 = "sha256-cj+luGF1SFnv+g3B6iCJVZAz4XXHo+z5H2iN5OXDpfc=";
   };
 
   dontWrapQtApps = true;
