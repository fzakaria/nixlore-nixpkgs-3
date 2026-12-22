From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] python3Packages.langchain-core: 1.8.1 -> 1.9.6
Date: Tue, 22 Dec 2026 23:11:20 +0000
Message-ID: <606194.patch.30a58d626afa@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/30a58d626afa4296aa966c2873994fe57c0e4df4
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231120.2AIX_FfWU_nz7tYJK6YxCbU_LGRtPFzTlb3mMKoaR4M@z>

---
 pkgs/development/python-modules/langchain-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 21e81b08d981..8e68655b42ad 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-core";
-  version = "1.8.1";
+  version = "1.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${finalAttrs.version}";
-    hash = "sha256-Ke+HhhwZTsP3aUYnl3QMoO4GLrKWyL1vvo0SLDaX9IM=";
+    hash = "sha256-0e5bMxNulJ5MULaspTbq4YCErIjqRRXg+1ojko2ZjaY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/core";
