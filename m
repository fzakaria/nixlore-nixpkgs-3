From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epub-thumbnailer: 0.0.1-unstable-2026-11-10 -> 0.0.1-unstable-2026-12-20
Date: Mon, 28 Dec 2026 13:06:38 +0000
Message-ID: <608471.patch.e6db1a3af7d0@nixpkgs.nixlore.dev>
In-Reply-To: <608471@nixpkgs.nixlore.dev>
References: <608471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608471/commits/e6db1a3af7d0ad8c47c78fb02f9ef87fc1f7409d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epub-thumbnailer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epub-thumbnailer/package.nix b/pkgs/by-name/ep/epub-thumbnailer/package.nix
index 699fac118c51..32e900cd166b 100644
--- a/pkgs/by-name/ep/epub-thumbnailer/package.nix
+++ b/pkgs/by-name/ep/epub-thumbnailer/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "epub-thumbnailer";
-  version = "0.0.1-unstable-2026-11-10";
+  version = "0.0.1-unstable-2026-12-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marianosimone";
     repo = "epub-thumbnailer";
-    rev = "cae24eac78efa9d6777a775701a1e789898901c0";
-    hash = "sha256-n4iKJcuu02FxGw+3DEl4MWIz7RsXYibBV3JH+/T9O60=";
+    rev = "e14dd08ec9ded3b899b24e6973350c86adc603c2";
+    hash = "sha256-6Oj3JhrUfeU5hnSac3mSbXAk4AnT2fo3lFFzyEetoo4=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
