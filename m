From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbs: 3.4.0 -> 3.4.1
Date: Fri, 18 Dec 2026 02:47:56 +0000
Message-ID: <604034.patch.b834c2365f64@nixpkgs.nixlore.dev>
In-Reply-To: <604034@nixpkgs.nixlore.dev>
References: <604034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604034/commits/b834c2365f646a4cb6e039a349a055c711b9c253
X-GitHub-Login: r-ryantm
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
