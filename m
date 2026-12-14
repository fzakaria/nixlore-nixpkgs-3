From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-editor: 6.9.0-4 -> 6.9.1
Date: Mon, 14 Dec 2026 14:11:37 +0000
Message-ID: <602335.patch.af49db1e9a2b@nixpkgs.nixlore.dev>
In-Reply-To: <602335@nixpkgs.nixlore.dev>
References: <602335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602335/commits/af49db1e9a2b65ae3f5e2606704e8c5292db6b46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leo-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leo-editor/package.nix b/pkgs/by-name/le/leo-editor/package.nix
index 307ef3a5eead..7ee2ebcae1e5 100644
--- a/pkgs/by-name/le/leo-editor/package.nix
+++ b/pkgs/by-name/le/leo-editor/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "leo-editor";
-  version = "6.9.0-4";
+  version = "6.9.1";
 
   src = fetchFromGitHub {
     owner = "leo-editor";
     repo = "leo-editor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-toyJdbTZVdAJMifE6o+PBvctmO4oBkPT46mOF6drP00=";
+    hash = "sha256-yWXWyxygJR4db6XvTpuv0KU1eLNJf2HEKUSjZ2WrDps=";
   };
 
   dontBuild = true;
