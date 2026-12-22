From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.langchain-fireworks: 1.8.0 -> 1.8.3
Date: Tue, 22 Dec 2026 23:11:30 +0000
Message-ID: <606194.patch.8c00d3ea79e5@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/8c00d3ea79e5ae70da10e2c156d22f4a99901842
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231130.p72rkDZ5sorxPhLyvo72MEIvoSBnZBqK1H4WNTcQbIA@z>

---
 .../python-modules/langchain-fireworks/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
index 11249a9b0422..c7067574c2d6 100644
--- a/pkgs/development/python-modules/langchain-fireworks/default.nix
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-fireworks";
-  version = "1.8.0";
+  version = "1.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-fireworks==${finalAttrs.version}";
-    hash = "sha256-HdvLQHazyvh9E0EGnX6GPAVFTiW6FDpsRQO7fTqc3ZE=";
+    hash = "sha256-jIEPYZmj0uHlcI05m7XhXaMgnQa9AJtza29hK29zmqU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/fireworks";
