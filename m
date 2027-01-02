From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai-core: 1.15.52 -> 1.15.56
Date: Sat, 02 Jan 2027 00:20:22 +0000
Message-ID: <610370.patch.14ac04b5f6af@nixpkgs.nixlore.dev>
In-Reply-To: <610370@nixpkgs.nixlore.dev>
References: <610370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610370/commits/14ac04b5f6af0c19c9586eab359b5d497e15e8da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
index a720ea79d41e..a78088ec2778 100644
--- a/pkgs/development/python-modules/crewai-core/default.nix
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-core";
-  version = "1.15.52";
+  version = "1.15.56";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-lyG3w2nvFkMFccnKIC+hprQ3gcxDcNxhE3nbd3HFgDk=";
+    hash = "sha256-7m1WHOINXacHZrJASQ1LwDTlrEFwH1IWGtD5skEQzsI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
