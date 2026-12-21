From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fasttransport: 0.0.4 -> 0.0.7
Date: Mon, 21 Dec 2026 23:58:37 +0000
Message-ID: <605773.patch.2b482c38db6b@nixpkgs.nixlore.dev>
In-Reply-To: <605773@nixpkgs.nixlore.dev>
References: <605773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605773/commits/2b482c38db6b80596d3010b7515ae88886dbaac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fasttransport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransport/default.nix b/pkgs/development/python-modules/fasttransport/default.nix
index 2b3bd5476db4..e2cab2f94d04 100644
--- a/pkgs/development/python-modules/fasttransport/default.nix
+++ b/pkgs/development/python-modules/fasttransport/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransport";
-  version = "0.0.4";
+  version = "0.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fasttransport";
     tag = finalAttrs.version;
-    hash = "sha256-t0Kc/w6BTQ1l3esnGam0sY1m3/W6C00ruYsmIfNwaWA=";
+    hash = "sha256-F/BwXpH8Mfv3ctYMaC9TX2GZSa7pUfFVqASP8o8D+rc=";
   };
 
   build-system = [
