From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: 3.34.2 -> 3.35.0
Date: Tue, 22 Dec 2026 15:35:25 +0000
Message-ID: <606008.patch.a36c47b349de@nixpkgs.nixlore.dev>
In-Reply-To: <606008@nixpkgs.nixlore.dev>
References: <606008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606008/commits/a36c47b349dedd834b8b52b301abfa4f0159718a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 840ea1a3ae03..3817676108e1 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -72,13 +72,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.34.2";
+  version = "3.35.0";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-Jf3oKW0cfC4uV1PV/AYKan0kD3n1w55vqQvHE5gk9jE=";
+    hash = "sha256-xKe898eKCmx+r893drVemBshKjx6gLh1D/KC7yl+0r0=";
   };
 
   postPatch = ''
