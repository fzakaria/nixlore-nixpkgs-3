From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphify: 0.9.128 -> 0.9.132
Date: Mon, 21 Dec 2026 22:10:56 +0000
Message-ID: <605738.patch.9be6811dc906@nixpkgs.nixlore.dev>
In-Reply-To: <605738@nixpkgs.nixlore.dev>
References: <605738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605738/commits/9be6811dc906363128bb83d3e11f859bb10da528
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
index d6feaf2257ee..0584eb7fbb33 100644
--- a/pkgs/by-name/gr/graphify/package.nix
+++ b/pkgs/by-name/gr/graphify/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "graphify";
-  version = "0.9.128";
+  version = "0.9.132";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Graphify-Labs";
     repo = "graphify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dAywUilkOUHC37PUsevDgoD9ooNuE4v6AlnS09B+LEk=";
+    hash = "sha256-QCDSRSCZ25QtReia7wOvC/n5tbRGnPHQV5eIQmRguFo=";
   };
 
   build-system = [
