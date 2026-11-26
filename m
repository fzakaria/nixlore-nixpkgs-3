From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomisc: 18.0.54 -> 18.0.59
Date: Thu, 26 Nov 2026 08:33:17 +0000
Message-ID: <593492.patch.91aed357b507@nixpkgs.nixlore.dev>
In-Reply-To: <593492@nixpkgs.nixlore.dev>
References: <593492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593492/commits/91aed357b507c99c53fbec54aaf173f38ea97cc7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomisc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomisc/default.nix b/pkgs/development/python-modules/aiomisc/default.nix
index 53c61aaa3780..958e755b3c3b 100644
--- a/pkgs/development/python-modules/aiomisc/default.nix
+++ b/pkgs/development/python-modules/aiomisc/default.nix
@@ -22,12 +22,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiomisc";
-  version = "18.0.54";
+  version = "18.0.59";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-B/0HoVOwChXnNFauXp7VIo6UE0aP744EVqwJZUeGkWw=";
+    hash = "sha256-o5UAEnXPTSVV5JwC1vPWu1hF9VbndXmxcuSYDRYMuuc=";
   };
 
   build-system = [
