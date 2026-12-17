From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] analog: 6.0.18 -> 6.0.19
Date: Thu, 17 Dec 2026 23:05:40 +0000
Message-ID: <603989.patch.3e718b049303@nixpkgs.nixlore.dev>
In-Reply-To: <603989@nixpkgs.nixlore.dev>
References: <603989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603989/commits/3e718b049303efa840adbe647dc6f3ddb02c296d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/analog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/analog/package.nix b/pkgs/by-name/an/analog/package.nix
index 1fe5fc0d2662..297b778e79bf 100644
--- a/pkgs/by-name/an/analog/package.nix
+++ b/pkgs/by-name/an/analog/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "analog";
-  version = "6.0.18";
+  version = "6.0.19";
 
   src = fetchFromGitHub {
     owner = "c-amie";
     repo = "analog-ce";
     tag = finalAttrs.version;
-    hash = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
+    hash = "sha256-guIcVVw38s9NEBzWNRpt7NkZo9XWCtf+D8iyw/RnZd8=";
   };
 
   buildInputs = [
