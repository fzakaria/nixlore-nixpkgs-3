From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] variety: 0.9.2 -> 0.9.3
Date: Sat, 19 Dec 2026 11:11:55 +0000
Message-ID: <604609.patch.9378328c0242@nixpkgs.nixlore.dev>
In-Reply-To: <604609@nixpkgs.nixlore.dev>
References: <604609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604609/commits/9378328c0242567dd5debf6f59a206e81898a142
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/variety/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/variety/package.nix b/pkgs/by-name/va/variety/package.nix
index adbe7bef81dc..c57c2a8a31ef 100644
--- a/pkgs/by-name/va/variety/package.nix
+++ b/pkgs/by-name/va/variety/package.nix
@@ -21,14 +21,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "variety";
-  version = "0.9.2";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "varietywalls";
     repo = "variety";
     tag = finalAttrs.version;
-    hash = "sha256-RIbGBlsaI87F+FSfoww8OxXSqA9G6sEkjHwZc6rUBu4=";
+    hash = "sha256-X3/9lzJ8bdT5lEk0wNw82xio9C6WX6LgtquXS4bqQUg=";
   };
 
   nativeBuildInputs = [
