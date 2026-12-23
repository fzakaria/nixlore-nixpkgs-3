From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetuml: 3.10 -> 3.11
Date: Wed, 23 Dec 2026 20:20:08 +0000
Message-ID: <606616.patch.cd3931688498@nixpkgs.nixlore.dev>
In-Reply-To: <606616@nixpkgs.nixlore.dev>
References: <606616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606616/commits/cd3931688498efa77493779baee1a09c28bf9f8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetuml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
index 6cbb20014ab6..dc626533fc06 100644
--- a/pkgs/by-name/je/jetuml/package.nix
+++ b/pkgs/by-name/je/jetuml/package.nix
@@ -14,11 +14,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jetuml";
-  version = "3.10";
+  version = "3.11";
 
   src = fetchurl {
     url = "https://github.com/prmr/JetUML/releases/download/v${finalAttrs.version}/JetUML-${finalAttrs.version}.jar";
-    hash = "sha256-X3mLfK06gQnZ9vzYX1CDw6r6krIuZU9DtujgcferxsM=";
+    hash = "sha256-yJGhwfgYPVYCXDh4CP1Wx2ekdN/uYAhV/B0TiF7WvI8=";
   };
 
   dontUnpack = true;
