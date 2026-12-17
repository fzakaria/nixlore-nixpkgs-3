From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croc: 11.7.3 -> 11.7.4
Date: Thu, 17 Dec 2026 17:12:47 +0000
Message-ID: <603844.patch.f5fbca75fb2c@nixpkgs.nixlore.dev>
In-Reply-To: <603844@nixpkgs.nixlore.dev>
References: <603844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603844/commits/f5fbca75fb2c11a16d7c6ce08f5e2975e212e44b
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/schollz/croc/releases/tag/v11.7.4
---
 pkgs/by-name/cr/croc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 71e3edd01be5..fc1e68d68873 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -11,13 +11,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "croc";
-  version = "11.7.3";
+  version = "11.7.4";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xpbPyK9sfl0A4xDZVsYaSDWLPXtggTHiXkphDXErDhk=";
+    hash = "sha256-6ngRINhBJBmtDD/AGkhuHmGwUI1q6zTYULXJX7BGlBw=";
   };
 
   vendorHash = "sha256-z0mlWklq4CBFP9ZEg7wNs4Cg5Hf2LhxJq0AYZ/NSnBU=";
