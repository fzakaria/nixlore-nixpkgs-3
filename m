From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xml-tooling-c: 3.3.0 -> 3.3.1
Date: Tue, 22 Dec 2026 20:41:09 +0000
Message-ID: <606122.patch.59bf548668c2@nixpkgs.nixlore.dev>
In-Reply-To: <606122@nixpkgs.nixlore.dev>
References: <606122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606122/commits/59bf548668c206448de41c5f312d2a47a9fdf715
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xml-tooling-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xml-tooling-c/package.nix b/pkgs/by-name/xm/xml-tooling-c/package.nix
index 45aa4ecfe1de..02a5789e6fd8 100644
--- a/pkgs/by-name/xm/xml-tooling-c/package.nix
+++ b/pkgs/by-name/xm/xml-tooling-c/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xml-tooling-c";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-xmltooling";
     tag = finalAttrs.version;
-    hash = "sha256-czmBu7ThDwq+x7FahgZDMHqid8jeUNnTuKMI/Fj4IIw=";
+    hash = "sha256-5aQTWY7OybcVVkQmiJ8dv3haJiEFf5MAmHksVvKmypg=";
   };
 
   buildInputs = [
