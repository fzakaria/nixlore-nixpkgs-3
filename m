From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-session: 6.8.0 -> 6.8.1
Date: Tue, 15 Dec 2026 02:12:45 +0000
Message-ID: <602607.patch.89d88a8d722f@nixpkgs.nixlore.dev>
In-Reply-To: <602607@nixpkgs.nixlore.dev>
References: <602607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602607/commits/89d88a8d722f97fafe2a913a653e8897299be7c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-session/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 434a5e626bf0..c36b2e29041b 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-session";
-  version = "6.8.0";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-session";
     tag = finalAttrs.version;
-    hash = "sha256-DAJpmnWRYSJNUQ6S5jxQM5IrnbdImVQ/CR5UAAOcQG4=";
+    hash = "sha256-v0CCjdxaMAOkACI+0TCcc6YqsmRQyujL9i7B09IXEoo=";
   };
 
   buildInputs = [
