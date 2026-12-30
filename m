From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emilua: 0.12.5 -> 0.12.6
Date: Wed, 30 Dec 2026 11:10:03 +0000
Message-ID: <609391.patch.af627de864d0@nixpkgs.nixlore.dev>
In-Reply-To: <609391@nixpkgs.nixlore.dev>
References: <609391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609391/commits/af627de864d0f7a66237dccd5d52dc0c5976ed86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index b1f36df7c0e7..37b84ea4c9e2 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "emilua";
-  version = "0.12.5";
+  version = "0.12.6";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "emilua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZRy4kQQhZDA0UfdRnChUDOauHpPy5Yx/C8lapCqsCi8=";
+    hash = "sha256-MbPyg+Ya17bEIHcxkLx73WAcpAq1QK4M3RojmiLAF2w=";
   };
 
   propagatedBuildInputs = [
