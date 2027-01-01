From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binary: 5.4 -> 5.4-fix-notes
Date: Fri, 01 Jan 2027 23:38:45 +0000
Message-ID: <610356.patch.b3c8c46564df@nixpkgs.nixlore.dev>
In-Reply-To: <610356@nixpkgs.nixlore.dev>
References: <610356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610356/commits/b3c8c46564df5c510ff21c26269c4bda638d047b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binary/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
index d218e3c13636..eac13816f4d1 100644
--- a/pkgs/by-name/bi/binary/package.nix
+++ b/pkgs/by-name/bi/binary/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "binary";
-  version = "5.4";
+  version = "5.4-fix-notes";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "fizzyizzy05";
     repo = "binary";
     tag = finalAttrs.version;
-    hash = "sha256-Yz+DMTf89QY7W6WrInNvHz8sx3uCOch/zU/FssY90eA=";
+    hash = "sha256-S5s8/16FF58M8HpXiavYtn/6QZ0YdZUSqfxp/DlYBQc=";
   };
 
   nativeBuildInputs = [
